# rocq-study

Rocq 스터디 숙제를 푸는 개인 저장소다. 교재는 [Software Foundations](https://softwarefoundations.cis.upenn.edu/) 1권 Logical Foundations이다.

**Private으로 둔다.** 교재가 풀이를 공개하지 말아 달라고 요청한다.

## 폴더

| 위치 | 내용 |
|---|---|
| `lf/` | 여기에 답을 쓴다 |
| `orig/` | 교재 원본. 채점 기준이라 고치지 않는다 |
| `check.py` | 별 1·2 필수 문제를 채점한다 (`Basics`, `Induction`, `Lists`) |

## 푸는 순서

1. `lf/Basics.v`에서 문제를 찾아 `Admitted.` 자리를 답으로 바꾼다.
2. 채점한다.

   ```bash
   python3 check.py                # 세 장 모두
   python3 check.py Basics         # 한 장
   python3 check.py Basics nandb   # 한 문제
   ```

3. 커밋한다.

내가 쓴 답만 보려면 `diff -r orig lf`를 쓴다.

## 준비물

Rocq 9.3.1 (`brew install rocq`). 없으면 `check.py`가 Docker 이미지로 채점한다.

교재 파일은 `orig/LICENSE`의 조건을 따른다.
