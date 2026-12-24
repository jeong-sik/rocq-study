#!/usr/bin/env python3
"""homework/ 폴더에 푼 숙제를 채점해요. 터미널의 Rocq(없으면 Docker)로 돌리고, 교재의 *Test.v 를 그대로 써요.
쓰는 법: python3 check.py                 세 장 모두 (Basics, Induction, Lists)
        python3 check.py Basics          한 장만
        python3 check.py Basics nandb    한 문제만 자세히"""
import re, shutil, subprocess, sys, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
VERSION = "9.3.1"
IMAGE = f"rocq/rocq-prover:{VERSION}-ocaml-5.3.0-flambda"
CHAPTERS = ("Basics", "Induction", "Lists")
DONE, TODO, BAD, CHANGED = "풀었어요", "아직이에요", "에러가 나요", "문제가 바뀌었어요"
HEAD = re.compile(r"^\(\*\* \*\*\*\* Exercise: (\d) stars?, ([^(]*)\((\w+)\)", re.M)
# 교재가 사람 채점으로 남긴 문제. 문장이 맞는지까지 여기서 본다.
PINS = {("Basics", "negation_fn_applied_twice"): "forall (f : bool -> bool), (forall (x : bool), f x = negb x) -> forall (b : bool), f (f b) = b"}
MAX_FIXES = 40


def blocks(text):
    """문제 이름마다 (시작, 끝) 글자 위치."""
    heads = list(HEAD.finditer(text))
    out = {}
    for i, m in enumerate(heads):
        limit = heads[i + 1].start() if i + 1 < len(heads) else len(text)
        end = re.compile(r"\[\] \*\)").search(text, m.start(), limit)
        out[m[3]] = (m.start(), end.end() if end else limit)
    return out


def strip_comments(text):
    out, depth, i = [], 0, 0
    while i < len(text):
        two = text[i:i + 2]
        if two == "(*":
            depth, i = depth + 1, i + 2
        elif two == "*)" and depth:
            depth, i = depth - 1, i + 2
        else:
            if not depth or text[i] == "\n":
                out.append(text[i])
            i += 1
    return "".join(out)


def local_rocq():
    """터미널의 rocq 가 채점 기준과 같은 판이면 그걸 쓴다. 아니면 Docker 로 돌린다."""
    if not (shutil.which("rocq") and shutil.which("timeout")):
        return False
    out = subprocess.run(["rocq", "--version"], capture_output=True, text=True).stdout
    return f"version {VERSION}\n" in out


def rocq(work, shell):
    if local_rocq():
        return subprocess.run(["bash", "-c", shell], cwd=work, capture_output=True, text=True).stdout
    run = subprocess.run(["docker", "run", "--rm", "--platform", "linux/amd64", "--network", "none", "-v", f"{work}:/lab", IMAGE, "bash", "-lc", "cd /lab || exit 3\n" + shell],
                         capture_output=True, text=True)
    if run.returncode not in (0, 1):
        sys.exit("Rocq 을 못 돌렸어요. Docker 가 켜져 있는지 봐 주세요.\n" + run.stderr.strip()[-400:])
    return run.stdout


def compile_all(work, texts, original, errors):
    """에러 난 문제만 교재 원본으로 되돌리면서 끝까지 컴파일한다."""
    todo = list(texts)
    for _ in range(MAX_FIXES):
        for ch in todo:
            (work / f"{ch}.v").write_text(texts[ch], encoding="utf-8")
        out = rocq(work, "for f in " + " ".join(todo) + "; do timeout 100 rocq compile -Q . LF $f.v > $f.out 2>&1 || { echo \"@@$f\"; cat $f.out; exit 1; }; done")
        if "@@" not in out:
            return
        ch, msg = re.search(r"@@(\w+)\n(.*)", out, re.S).groups()
        at = re.search(rf'File "\./{ch}\.v", line (\d+), characters [\d-]+:\n(Error.*)', msg, re.S)
        if not at:
            sys.exit(f"{ch}.v 가 100초 안에 안 끝났거나 알 수 없는 에러예요.\n{msg[-600:]}")
        pos = sum(len(l) + 1 for l in texts[ch].split("\n")[:int(at[1]) - 1])
        name = next((n for n, (a, b) in blocks(texts[ch]).items() if a <= pos < b), None)
        if name is None or (ch, name) in errors:
            sys.exit(f"{ch}.v 의 문제 바깥에서 에러가 났어요. 바로 앞 문제에서 마침표나 *) 를 빠뜨렸는지 보세요.\n{at[2].strip()}")
        a, b = blocks(texts[ch])[name]
        errors[ch, name] = (texts[ch][a:pos].count("\n"), at[2].strip())
        oa, ob = blocks(original[ch])[name]
        texts[ch] = texts[ch][:a] + original[ch][oa:ob] + texts[ch][b:]
        todo = todo[todo.index(ch):]
    sys.exit("에러가 너무 많아요. 한 장씩 채점해 주세요.")


def grade(folder, chapters):
    need = CHAPTERS[:max(CHAPTERS.index(c) for c in chapters) + 1]
    mine = {c: (Path(folder) / f"{c}.v").read_text(encoding="utf-8") for c in need}
    original = {c: (ROOT / "textbook" / f"{c}.v").read_text(encoding="utf-8") for c in need}
    errors, rows = {}, []
    with tempfile.TemporaryDirectory(dir=ROOT, prefix=".check-") as tmp:
        work = Path(tmp)
        compile_all(work, dict(mine), original, errors)
        tests = []
        for c in chapters:
            (work / f"{c}Test.v").write_text((ROOT / "textbook" / f"{c}Test.v").read_text(encoding="utf-8"), encoding="utf-8")
            tests.append(f"{c}Test")
        for (c, n), st in PINS.items():
            if c in chapters:
                (work / f"Pin_{n}.v").write_text(f"From LF Require Import {c}.\nCheck ({n} : {st}).\nPrint Assumptions {n}.\n", encoding="utf-8")
                tests.append(f"Pin_{n}")
        rocq(work, " ".join(f"(timeout 100 rocq compile -w none -Q . LF {t}.v > {t}.out 2>&1; true) &" for t in tests) + " wait")
        outs = {t: (work / f"{t}.out").read_text(encoding="utf-8") for t in tests}
    for c in chapters:
        parts = re.split(r"-{19}  (\w+)  -{20}", outs[f"{c}Test"].split("Summary")[0])
        official = dict(zip(parts[1::2], parts[2::2]))
        have = blocks(mine[c])
        for m in HEAD.finditer(original[c]):
            name = m[3]
            row = dict(ch=c, id=name, star=int(m[1]), optional="optional" in m[2], state=TODO, note="")
            rows.append(row)
            if name not in have:
                row.update(state=CHANGED, note="문제 제목 줄이 없어졌어요. textbook/ 에서 다시 복사해 주세요.")
                continue
            a, b = have[name]
            block, line = mine[c][a:b], mine[c][:a].count("\n") + 1
            row["line"] = line
            if (c, name) in errors:
                off, msg = errors[c, name]
                row.update(state=BAD, line=line + off, note=msg)
                continue
            left = strip_comments(block).count("Admitted.")
            text = outs.get(f"Pin_{name}") if (c, name) in PINS else official.get(name, "")
            if (c, name) in PINS and ("not found" in text or "Error" in text):
                "not found" in text or row.update(state=CHANGED, note="정리 문장이 문제와 달라요. 가정이 f x = negb x 인지 보세요.")
            elif left:
                row["note"] = "" if block == original[c][slice(*blocks(original[c])[name])] else f"Admitted 가 {left}개 남았어요."
            elif "Missing:" in text or "Type: wrong" in text:
                row.update(state=CHANGED, note="정리의 이름이나 문장이 바뀌었어요. textbook/ 와 비교해 보세요.")
            else:
                axioms = sorted({x.split(".")[-1] for x in re.findall(r"(?m)^([\w.']+) :(?=\s)", text)})
                row.update(state=DONE, note="아직 Admitted 인 " + ", ".join(axioms) + " 를 빌려 썼어요." if axioms else "")
    return rows


def main():
    args = sys.argv[1:]
    if args and args[0] not in CHAPTERS:
        sys.exit("장 이름은 " + ", ".join(CHAPTERS) + " 가운데 하나예요.")
    chapters, only = (args[0],) if args else CHAPTERS, args[1] if len(args) > 1 else None
    rows = grade(ROOT / "homework", chapters)
    if only and not any(r["id"] == only for r in rows):
        sys.exit(f"{args[0]} 에 {only} 라는 문제가 없어요.")
    for c in chapters:
        home = [r for r in rows if r["ch"] == c and r["star"] <= 2 and not r["optional"]]
        if not only:
            print(f"\n{c}  별 1·2 숙제 {len(home)}개 가운데 {sum(r['state'] == DONE for r in home)}개")
        for r in rows:
            shown = r["id"] == only if only else r in home or r["state"] in (BAD, CHANGED)
            if r["ch"] == c and shown:
                print(f"  {'★' * r['star']:<4} {r['id']}: {r['state']}" + (f"  ({c}.v {r['line']}줄)" if r["state"] != DONE and "line" in r else ""))
                if r["note"]:
                    print("       " + r["note"].replace("\n", "\n       "))


if __name__ == "__main__":
    main()
