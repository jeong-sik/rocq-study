# 첫날: 사탕 봉투와 도미노

2026-12-24. `Basics`와 `Induction`의 별 1·2 숙제를 이야기 퀴즈로 풀었다. 20문제 가운데 19개를 풀었다. 답은 접어 두었으니 먼저 맞혀 보고 펼친다.

## 경우마다 답 적기

키워드: 패턴 매칭 (`match`)

**1. 거실에 불이 있다. 엄마와 아빠가 둘 다 자면 꺼지고, 한 명이라도 깨어 있으면 켜져 있다. 엄마는 자고 있다. 불은 언제 켜져 있을까?**

<details><summary>답</summary>

아빠가 안 잘 때. 첫 번째가 참이면 두 번째를 뒤집으면 된다.

숙제: `nandb`

</details>

**2. 「셋 다 참일 때만 참」인 함수다. 첫 번째가 참이다. 다음은 뭘 볼까?**

<details><summary>답</summary>

나머지 둘이 다 참인지 본다. 이미 있는 「둘 다 참」 함수를 쓴다.

숙제: `andb3`

</details>

**3. 3 팩토리얼은 6이다. 4 팩토리얼을 가장 쉽게 구하는 방법은?**

<details><summary>답</summary>

4 × 6. 하나 작은 답에 자기를 곱한다. 이게 재귀다.

숙제: `factorial`

</details>

**4. 내 사탕이 친구보다 적다. 하나를 더 받았다. 친구 것과 비교하면?**

<details><summary>답</summary>

많아야 친구와 같다. 「작다」는 「하나 더해도 넘지 않는다」와 같은 말이다.

숙제: `ltb`

</details>

**5. A-와 B+ 가운데 누가 높을까? A-와 A+처럼 글자가 같으면 뭘 볼까?**

<details><summary>답</summary>

A-가 높다. 글자를 먼저 보고, 같을 때만 +와 -를 본다.

숙제: `grade_comparison`

</details>

**6. A-에서 한 칸 내리면?**

<details><summary>답</summary>

B+. 글자가 하나 내려가고 뒤는 다시 +가 된다.

숙제: `lower_grade`

</details>

## 나눠 보기

키워드: 경우 나누기 (`destruct`), 모순

**7. 「엄마도 자고 아빠도 잔다」는 진짜다. Rocq가 묻는다. 「엄마가 깨어 있는 경우는?」**

<details><summary>답</summary>

말이 안 된다. 일어날 수 없는 경우는 그 조건으로 끝낸다. 이게 모순이다.

숙제: `andb_true_elim2`

</details>

**8. 몇 개 들었는지 모르는 봉투에 사탕 하나를 더 넣었다. 비어 있을 수 있을까?**

<details><summary>답</summary>

없다. 적어도 방금 넣은 하나가 있다.

숙제: `zero_nbeq_plus_1`

</details>

**9. 학점 글자는 다섯 개뿐이다. 「어떤 글자든 자기와 같다」를 어떻게 보일까?**

<details><summary>답</summary>

다섯 개를 하나씩 확인한다. 끝이 있으면 도미노가 필요 없다.

숙제: `letter_comparison`

</details>

**10. 「F보다 높은 글자를 한 칸 내리면 낮아진다.」 그 글자가 F라면?**

<details><summary>답</summary>

말이 안 된다. 처음에 F보다 높다고 했다.

숙제: `lower_letter_lowers`

</details>

## 같은 것끼리 바꾸기

키워드: 다시 쓰기 (`rewrite`)

**11. 철수와 영희의 사탕 수가 같고, 영희와 민수도 같다. 철수 + 영희 = 영희 + 민수를 보이려면?**

<details><summary>답</summary>

철수를 영희로, 민수를 영희로 바꾼다. 양쪽이 똑같아진다.

숙제: `plus_id_exercise`

</details>

**12. 빈 접시가 3개 있다. 접시마다 사탕을 1개씩 놓았다. 모두 몇 개일까?**

<details><summary>답</summary>

3개. 접시가 `p`개면 `p`개다. 그래서 `p × 1 = p`다.

숙제: `mult_n_1`

</details>

**13. 넣은 것을 그대로 돌려주는 기계에 동전을 앞면으로 두 번 넣으면?**

<details><summary>답</summary>

앞면.

숙제: `identity_fn_applied_twice`

</details>

**14. 넣은 것을 뒤집는 기계에 동전을 앞면으로 두 번 넣으면?**

<details><summary>답</summary>

앞면. 두 번 뒤집으면 처음으로 돌아온다.

숙제: `negation_fn_applied_twice`

</details>

**15. 늦은 날이 0~8일이면 그대로, 9~16일이면 한 칸 내려간다. 5일 늦은 B와 10일 늦은 A는?**

<details><summary>답</summary>

B와 A-.

숙제: `no_penalty_for_mostly_on_time`, `graded_lowered_once`

</details>

## 도미노

키워드: 귀납법 (`induction`), 귀납 가정

**16. 빈 접시 0개에는 사탕이 0개다. 빈 접시를 하나 더 놓으면? 1000개를 놓으면?**

<details><summary>답</summary>

계속 0개다. 1000개를 세지 않아도 안다. 첫 도미노가 넘어졌고, 앞이 맞으면 다음도 맞기 때문이다.

숙제: `basic_induction`

</details>

**17. 두 봉투를 합친 뒤에 하나를 넣는 것과, 한쪽에 먼저 넣고 합치는 것은 다를까? 봉투 세 개를 합치는 순서는?**

<details><summary>답</summary>

둘 다 전체 개수가 같다.

숙제: `basic_induction`

</details>

**18. 똑같이 든 두 봉투에 하나씩 더 넣으면 모두 몇 개 늘까?**

<details><summary>답</summary>

2개.

숙제: `double_plus`

</details>

**19. 똑같이 든 두 봉투에서 하나씩 같이 꺼내면?**

<details><summary>답</summary>

여전히 똑같다. 둘 다 빌 때까지 그렇다.

숙제: `eqb_refl`

</details>

**20. 둘째 도미노부터 쓰는 쪽지에는 뭐라고 적혀 있을까?**

<details><summary>답</summary>

「앞 도미노는 맞았다.」 이름은 귀납 가정이고, 코드에서는 `IHn'`이다.

숙제: `basic_induction`, `double_plus`, `eqb_refl`

</details>

## 틀렸던 두 개

- 빈 접시에 1개씩 놓았을 때를 「접시 수의 두 배」라고 답했다. 처음이 0개라서 새로 놓은 것만 세면 된다.
- 10일 늦은 A를 「그대로 A」라고 답했다. 10일은 9~16일 줄에 들어가서 A-가 된다.

## 내가 했던 질문

- **이거 Lisp 같은 건가?** 괄호가 많아 비슷해 보이지만 OCaml의 variant에 가깝다. `S (S O)`는 `S`가 두 개라서 2다.
- **3 + 2를 Rocq로 계산한다는 말인가?** 계산도 하지만 목적은 증명이다. 계산은 숫자 하나를 확인하고, 증명은 모든 숫자에서 맞다는 것을 보인다.
- **Rocq는 프로그래밍 언어인가?** 맞다. 거기에 증명 검사기가 붙어 있다. 증명이 틀리면 컴파일이 안 된다.
- **상태 머신으로 써도 되겠는데?** 된다. 「끝난 작업은 어떤 이벤트가 와도 다시 살아나지 않는다」를 증명해 봤다. 이벤트 한 번은 `destruct`, 몇 번이든은 `induction`이다.
- **귀납?** 도미노의 진짜 이름이다. 평소에 말하는 귀납은 몇 가지를 보고 짐작하는 것이지만, 수학적 귀납법은 전부 맞다는 증명이다.

## 스터디에서 물어볼 것

- 말이 안 되는 경우를 `rewrite`로 끝냈다. 더 깔끔한 방법이 있을까? (`Tactics` 장의 `discriminate`)
- 귀납법은 어느 변수에 써야 할까? (함수가 먼저 들여다보는 쪽)
- 실제 일에서 상태 머신은 어디까지 증명할까?

## 남은 것

- `double_bin`: 별 3 문제 `binary`를 먼저 풀어야 한다.
