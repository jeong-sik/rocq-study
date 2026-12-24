(** * 탐정 이야기 세 편

    사건마다 먼저 말로 추리하고, 그다음 같은 추리를 코드로 적는다.

    단서를 책상에 올린다        intros
    단서 두 개를 잇는다         rewrite ... in ...
    용의자를 한 명씩 본다       destruct
    재 본 결과를 수첩에 적는다  destruct (...) eqn:이름
    그 사람의 정보를 찾아본다   simpl in ...
    말이 안 된다, 탈락          discriminate
    딱 맞다                     reflexivity

    Rocq 는 단서가 진짜인지는 모른다. 단서가 맞다면 결론도 맞다는 것만 확인한다.

    돌려 보기: rocq compile notes/DetectiveStories.v *)

(** * 사건 1. 사라진 케이크 *)
Module 케이크.

(**           키가 크다   왼손잡이
    집사         ○           ○
    요리사       ✕           ○
    정원사       ○           ✕      *)
Inductive 용의자 := 집사 | 요리사 | 정원사.

Definition 키가_큰가 (사람 : 용의자) : bool :=
  match 사람 with
  | 집사   => true
  | 요리사 => false
  | 정원사 => true
  end.

Definition 왼손잡이인가 (사람 : 용의자) : bool :=
  match 사람 with
  | 집사   => true
  | 요리사 => true
  | 정원사 => false
  end.

(** 말로 하는 추리.
    편지를 쓴 사람이 범인이니, 범인도 왼손잡이다.
    요리사는 키가 작으니 아니다. 정원사는 오른손잡이니 아니다.
    남은 사람은 집사다. *)
Theorem 범인은_집사다 : forall 범인 편지쓴이 : 용의자,
  편지쓴이 = 범인 ->
  키가_큰가 범인 = true ->
  왼손잡이인가 편지쓴이 = true ->
  범인 = 집사.
Proof.
  intros 범인 편지쓴이 같은_사람이다 키가_크다 왼손잡이다.
  rewrite 같은_사람이다 in 왼손잡이다.
  destruct 범인.
  - reflexivity.
  - simpl in 키가_크다. discriminate.
  - simpl in 왼손잡이다. discriminate.
Qed.

(** 왼손잡이 단서를 빼면 정원사를 탈락시킬 이유가 없다. 그래서 막힌다. *)
Theorem 단서가_모자란다 : forall 범인 : 용의자,
  키가_큰가 범인 = true -> 범인 = 집사.
Proof.
  intros 범인 키가_크다.
  destruct 범인.
  - reflexivity.
  - discriminate.
  - simpl in 키가_크다. Fail discriminate.
Abort.

End 케이크.

(** * 사건 2. 낮은 문 *)
Module 낮은_문.
Import 케이크.

Definition 문에_부딪히나 (사람 : 용의자) : bool :=
  if 키가_큰가 사람 then true else false.

(** 말로 하는 추리.
    범인은 문에 안 부딪혔다. 키를 재 보고 수첩에 적는다.
    크다면 부딪혔어야 하니 말이 안 된다.
    작다면, 키가 작은 사람은 요리사뿐이다. *)
Theorem 안_부딪혔으면_요리사 : forall 사람 : 용의자,
  문에_부딪히나 사람 = false -> 사람 = 요리사.
Proof.
  intros 사람 안_부딪혔다.
  unfold 문에_부딪히나 in 안_부딪혔다.
  destruct (키가_큰가 사람) eqn:키를_쟀다.
  - discriminate.
  - destruct 사람.
    + simpl in 키를_쟀다. discriminate.
    + reflexivity.
    + simpl in 키를_쟀다. discriminate.
Qed.

End 낮은_문.

(** * 사건 3. 사탕 5개를 훔친 키 큰 요리사 *)
Module 사탕.

(**           키가 크다   훔친 사탕
    집사         ○           2
    요리사       ○           5
    정원사       ✕           5      *)
Inductive 용의자 := 집사 | 요리사 | 정원사.

Definition 키가_큰가 (사람 : 용의자) : bool :=
  match 사람 with
  | 집사   => true
  | 요리사 => true
  | 정원사 => false
  end.

Definition 훔친_사탕 (사람 : 용의자) : nat :=
  match 사람 with
  | 집사   => 2
  | 요리사 => 5
  | 정원사 => 5
  end.

(** 말로 하는 추리.
    집사는 2개만 훔쳤으니 아니다. 정원사는 키가 작으니 아니다.
    남은 사람은 요리사다. *)
Theorem 범인은_요리사다 : forall 범인 : 용의자,
  키가_큰가 범인 = true ->
  훔친_사탕 범인 = 5 ->
  범인 = 요리사.
Proof.
  intros 범인 키가_크다 다섯개다.
  destruct 범인.
  - simpl in 다섯개다. discriminate.
  - reflexivity.
  - simpl in 키가_크다. discriminate.
Qed.

End 사탕.
