(** * 약속 다섯 개로 보는 1강과 2강

    Rocq 가 하는 일은 셋이다. 만들고, 약속하고, 보여 준다.
    쉬운 약속부터 풀면서 한 번에 새 도구를 꺼낸다.

    다 아는 값이다        reflexivity   똑같다
    「~라면」이 있다      intros        해보자
                          rewrite       쪽지를 쓰자
    몇 가지뿐이다         destruct      나눠 보자
    끝이 없다             induction     도미노로 하자

    돌려 보기: rocq compile notes/FivePromises.v *)

From Stdlib Require Import Arith.

(** * 1강 Basics *)

(** 봉지는 열림 아니면 닫힘이다. *)
Inductive 봉지 := 열림 | 닫힘.

Definition 바꾸기 (지금 : 봉지) : 봉지 :=
  match 지금 with
  | 열림 => 닫힘
  | 닫힘 => 열림
  end.

(** 약속 1. 열린 봉지를 바꾸면 닫힌다.
    다 아는 값이라 계산만 하면 끝난다. *)
Theorem 약속1 : 바꾸기 열림 = 닫힘.
Proof. reflexivity. Qed.

(** 약속 2. 닫혀 있다면, 바꾸면 열린다.
    화살표 앞의 「닫혀 있다면」을 쪽지로 쥐고 쓴다. *)
Theorem 약속2 : forall 지금 : 봉지, 지금 = 닫힘 -> 바꾸기 지금 = 열림.
Proof.
  intros 지금 닫혀있다.
  rewrite 닫혀있다.
  reflexivity.
Qed.

(** 약속 3. 두 번 바꾸면 제자리다.
    쪽지가 없으니 두 경우를 다 본다. 둘뿐이라 할 수 있다. *)
Theorem 약속3 : forall 지금 : 봉지, 바꾸기 (바꾸기 지금) = 지금.
Proof.
  intros 지금.
  destruct 지금.
  - reflexivity.      (* 열림일 때 *)
  - reflexivity.      (* 닫힘일 때 *)
Qed.

(** * 2강 Induction *)

(** 약속 4. 0개를 더하면 그대로다.
    개수는 끝이 없어서 다 볼 수 없다. 그래서 도미노로 한다. *)
Theorem 약속4 : forall 개수 : nat, 개수 + 0 = 개수.
Proof.
  intros 개수.
  induction 개수 as [| 이전 이전까지_맞다].
  - reflexivity.             (* 0개: 맞다 *)
  - simpl.                   (* 하나 빼 둔다 *)
    rewrite 이전까지_맞다.   (* 나머지는 쪽지로 *)
    reflexivity.             (* 똑같다 *)
Qed.

(** 첫째 날 1개, 둘째 날 2개, 셋째 날 3개. 날마다 하나씩 더 받는다. *)
Fixpoint 모은_사탕 (날 : nat) : nat :=
  match 날 with
  | O      => 0
  | S 어제 => S 어제 + 모은_사탕 어제
  end.

(** simpl 은 너무 많이 펼친다. 하루치만 펼치려고 따로 적는다. *)
Lemma 하루치만_펼치기 : forall 어제 : nat,
  모은_사탕 (S 어제) = S 어제 + 모은_사탕 어제.
Proof. reflexivity. Qed.

(** 약속 5. 사탕 계단 두 개를 붙이면 직사각형이다.

        ●○○○
        ●●○○
        ●●●○     3줄, 4칸. 계단 하나는 그 절반인 6개다.

    nat 에서는 5 / 2 가 2 라서, 나누기 대신 두 배로 적는다. *)
Theorem 약속5 : forall 날 : nat, 2 * 모은_사탕 날 = 날 * (날 + 1).
Proof.
  intros 날.
  induction 날 as [| 어제 어제까지_맞다].
  - reflexivity.
  - rewrite 하루치만_펼치기.       (* 오늘 치를 빼 둔다 *)
    rewrite Nat.mul_add_distr_l.   (* 두 계단에 나눠 준다 *)
    rewrite 어제까지_맞다.         (* 어제까지는 쪽지로 *)
    ring.                          (* 남은 계산은 맡긴다 *)
Qed.
