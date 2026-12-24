(** 같은 증명을 두 번 적었다. 첫째는 원래 이름, 둘째는 쉬운 우리말이다.
    약속: 기다리는 검사 번호와 다른 번호의 결과가 오면 받지 않는다.
    돌려 보기: rocq compile notes/EasyKoreanProof.v *)

From Stdlib Require Import PeanoNat.

(** * 원래 이름 *)

Inductive task :=
  | Working
  | Waiting_for_review (number : nat).

Inductive answer := Accepted | Refused.

Definition receive (now : task) (arrived : nat) : answer :=
  match now with
  | Working => Refused
  | Waiting_for_review number =>
      if arrived =? number then Accepted else Refused
  end.

Theorem old_result_refused : forall number arrived : nat,
  (arrived =? number) = false ->
  receive (Waiting_for_review number) arrived = Refused.
Proof.
  intros number arrived.
  intros different.
  simpl.
  rewrite different.
  reflexivity.
Qed.

(** * 쉬운 우리말 *)

(** 명령에 별명을 붙인다. 공부할 때만 쓴다. *)
Tactic Notation "아무거나_쥐자" ident(a) ident(b) := intros a b.
Tactic Notation "라고_해보자" ident(a) := intros a.
Tactic Notation "따라가보자" := simpl.
Tactic Notation "쪽지를_쓰자" constr(a) := rewrite a.
Tactic Notation "똑같다_끝" := reflexivity.

Inductive 일 :=
  | 일하는중
  | 검사기다림 (번호 : nat).

Inductive 대답 := 받는다 | 안받는다.

Definition 결과가_오면 (지금 : 일) (온번호 : nat) : 대답 :=
  match 지금 with
  | 일하는중 => 안받는다
  | 검사기다림 번호 => if 온번호 =? 번호 then 받는다 else 안받는다
  end.

Theorem 옛날_결과는_안받는다 : forall 번호 온번호 : nat,
  (온번호 =? 번호) = false ->
  결과가_오면 (검사기다림 번호) 온번호 = 안받는다.
Proof.
  아무거나_쥐자 번호 온번호.
  라고_해보자 번호가_다르다.
  따라가보자.
  쪽지를_쓰자 번호가_다르다.
  똑같다_끝.
Qed.
