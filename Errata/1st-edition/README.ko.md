# 1판 정오표

*An English version is in [README.md](README.md).*

배균섭, 『계량약리학 with NONMEM and R』(*Pharmacometrics with NONMEM and R*) 1판. 2026-12-31 작성.

"국"은 국문판, "영"은 영문판의 쪽번호이다. 같은 언어 안에서는 전자책, 종이책(무선), 양장본의 쪽번호가
같다.

아래의 수정은 2판에 반영한다. 수정 대상은 8장과 11장의 본문뿐이다. 이 저장소의 코드, 제어파일, 출력,
그림은 영향을 받지 않으며, 모두 1판에 인쇄된 그대로 둔다.

| | 수정하는 것 | 위치 |
|---|---|---|
| 1 | FOCE-I 와 Laplacian 목적함수의 곡률 항 | 8.3-8.5절 |
| 2 | CWRES 가 사용하는 선형화에 관한 설명 | 11.6절 |

## 1. FOCE-I 와 Laplacian 의 곡률 항 (8장)

### 오류의 내용

8.3절의 FOCE-I 개인 목적함수와 8.4절의 "정확한 곡률 항"에 잔차분산 $`V`$ 를 $`\boldsymbol{\eta}`$ 로
미분한 항이 빠져 있다. 두 식은 잔차 오차가 가법일 때에만 옳다. 책에 인용한 NONMEM 의 결과는 옳다.
틀린 것은 NONMEM 이 계산하는 내용을 기술한 식과, R 재구현에서 인용한 수치이다(R 패키지 `nmw` 도
0.6.0 까지 같은 항이 빠져 있었다).

### FOCE-I 의 목적함수 (8.3절, 국 103쪽, 영 113쪽)

인쇄된 식:

```math
O_i=q_i(\hat{\boldsymbol{\eta}}_i)+\log|\boldsymbol{\Omega}|
+\log\bigl|\boldsymbol{\Omega}^{-1}+\mathbf{G}_i^{\mathsf T}\operatorname{diag}(V_i)^{-1}\mathbf{G}_i\bigr|
```

옳은 식:

```math
O_i=q_i(\hat{\boldsymbol{\eta}}_i)+\log|\boldsymbol{\Omega}|
+\log\Bigl|\boldsymbol{\Omega}^{-1}+\sum_j\Bigl(\frac{1}{V_{ij}}
+\frac{V_{ij}'^{\,2}}{2V_{ij}^{2}}\Bigr)\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}\Bigr|,
\qquad V_{ij}'=\frac{\partial V_{ij}}{\partial F_{ij}}
```

여기서 $`\mathbf{g}_{ij}=\partial F_{ij}/\partial\boldsymbol{\eta}`$ 는 $`\mathbf{G}_i`$ 의 $`j`$ 번째 행이다.
셋째 항은 최빈값에서 $`\tfrac12 q_i`$ 의 곡률을 관측값에 대한 기댓값으로 바꾼 것이다.

"**1차 헤시안.** 곡률 항은 $`\mathbf{G}_i`$, 즉 $`F`$ 의 1계 도함수만 사용하고 2계 도함수는 무시한다.
다음 절의 Laplacian 은 이 항을 복원한다"는 항목은 다음과 같이 읽는다. **기대 헤시안.** 곡률 항은
$`\tfrac12 q_i`$ 의 헤시안을 기댓값으로 바꾼 것이다. 잔차에 비례하는 항은 기댓값이 0 이므로 $`F`$ 의 2계
도함수가 사라지고, $`F`$ 와 $`V`$ 의 1계 도함수만 남는다. 다음 절의 Laplacian 은 헤시안을 그대로
사용한다.

### 정확한 곡률 항 (8.4절, 국 103-104쪽, 영 114쪽)

인쇄된 내용: 관측치마다의 기여와 Laplacian 의 헤시안이 다음과 같다.

```math
\frac{\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}-r_{ij}\,\mathbf{D}_{ij}}{V_{ij}},
\qquad
\mathbf{H}^{\text{sum}}_i=\boldsymbol{\Omega}^{-1}
+\sum_j\frac{\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}-r_{ij}\mathbf{D}_{ij}}{V_{ij}}
```

옳은 식($`r=Y-F`$, $`V'=\partial V/\partial F`$, $`V''=\partial^2V/\partial F^2`$):

```math
\mathbf{H}^{\text{sum}}_i=\boldsymbol{\Omega}^{-1}
+\sum_j\bigl(a_{2,ij}\,\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}+a_{1,ij}\,\mathbf{D}_{ij}\bigr)
```

```math
a_1=\frac12\Bigl(\frac{V'}{V}-\frac{2r}{V}-\frac{r^2V'}{V^2}\Bigr),
\qquad
a_2=\frac1V+\frac12\Bigl(\frac{V''}{V}-\frac{V'^2}{V^2}\Bigr)
+\frac{2rV'}{V^2}-\frac{r^2V''}{2V^2}+\frac{r^2V'^2}{V^3}
```

가법 오차에서는 $`a_1=-r/V`$, $`a_2=1/V`$ 이며 이것이 인쇄된 식이다. "$`r_{ij}^2/V_{ij}`$ 의 문자 그대로의
2계 도함수"에 관한 괄호 안의 설명은 이 경우에 해당한다.

이에 따라 다음 두 문장은 아래와 같이 읽는다.

- "FOCE-I 와 Laplacian 의 차이는 단 한 항에 있다"는 다음과 같이 읽는다. FOCE-I 와 Laplacian 의 차이는
  곡률 항에 있다. FOCE-I 가 기댓값으로 바꾼 헤시안을 Laplacian 은 그대로 사용한다.
- "**FOCE-I 는 여기서 $`-\,r_{ij}\mathbf{D}_{ij}`$ 항을 생략한 것이다.**"는 다음과 같이 읽는다. FOCE-I 는
  여기서 $`a_1`$ 과 $`a_2`$ 를 기댓값으로 바꾼 것이다. $`E(r)=0`$, $`E(r^2)=V`$ 이므로 $`E(a_1)=0`$,
  $`E(a_2)=1/V+V'^2/(2V^2)`$ 이고 $`\mathbf{D}_{ij}`$ 가 사라진다.

### 세 방법의 비교 (8.5절, 국 104쪽, 영 115쪽)

| | FO | FOCE-I | Laplacian |
|---|---|---|---|
| 곡률 항이 쓰는 것, 인쇄된 내용 | 없음 | $`\mathbf{G}`$ 만 | $`\mathbf{G}`$ 와 $`\mathbf{D}`$ |
| 곡률 항이 쓰는 것, 옳은 내용 | 없음 | $`\mathbf{G}`$ 와 $`V'`$ (기대 헤시안) | $`\mathbf{G}`$, $`\mathbf{D}`$, $`V'`$, $`V''`$ (정확한 헤시안) |

"FOCE-I 에서 Laplacian 으로의 변화는 헤시안에 $`-\,r_{ij}\mathbf{D}_{ij}/V_{ij}`$ 한 항을 복원한
것이다"는 "FOCE-I 에서 Laplacian 으로의 변화는 헤시안의 기댓값을 실제 값으로 되돌린 것이다"로 읽는다.

### R 재구현과의 수치 대조 (8.5절, 국 107쪽, 영 117쪽)

| | R, 인쇄된 값 | R, 수정된 값 | NONMEM |
|---|---:|---:|---:|
| FO 의 OFV | 57.32106 | 57.32106 | 57.321 |
| FOCE-I 의 OFV | 92.22 | 92.831 | 92.831 |
| Laplacian-I 의 OFV | 93.69 | 93.559 | 93.559 |
| Laplacian-I 의 $`K_a`$ | 1.483 | 1.505 | 1.51 |
| Laplacian-I 에서 $`K_a`$ 의 개체간 분산 | 0.428 | 0.437 | 0.437 |

수정된 값은 R 4.6.2 와 `nmw` 0.6.1 에서 얻었다. 인쇄된 값은 상자에 기재한 대로 R 4.6.1 과 `nmw` 0.6.0
의 것이다. 수정하면 FOCE-I 와 Laplacian-I 의 목적함수값이 NONMEM 과 인쇄 정밀도까지 일치하고,
파라미터는 유효숫자 셋째 자리에서 같거나 1 다르다. 인쇄된 목적함수값의 차이 0.6 과 0.13 은 구현 세부가
아니라 빠진 항에서 생긴 것이다. R 판본에 따라 $`K_a`$ 와 그 개체간 분산이 1% 남짓 달라진다는 상자의
관찰은 `nmw` 0.6.0 에서 얻은 것이다.

## 2. CWRES 가 사용하는 선형화 (11장)

11.6절(국 160쪽, 영 176쪽)은 CWRES 가 "집단을 기준으로 삼는 주변 진단 지표이면서도, FOCE-I 가 실제로
최소화하는 조건부 선형화를 사용한다"고 하였다. 뒷부분은 "FOCE-I 와 같은 지점(EBE)에서 전개한 선형화를
사용한다"로 읽는다.

잔차분산이 $`\boldsymbol{\eta}`$ 에 의존하면, NONMEM 이 FOCE-I 에서 최소화하는 목적함수는 그 선형화의
확장최소제곱 목적함수가 아니다. 결합 오차모형의 theophylline 자료(8.5절의 수치를 얻은 예제)에서 CWRES 의
$`E(\mathbf{y})`$ 와 $`\mathbf{C}`$ 를 확장최소제곱 목적함수에 대입하면 최종 추정치에서 88.19 이고, FOCE-I
의 목적함수값은 92.83 이다. 두 값은 가법 오차에서는 같다. CWRES 의 정의와 용도는 영향을 받지 않는다.

## 부록 A 에 관한 참고

부록 A(국 383쪽, 영 421쪽)는 `nmw` 0.6.0 을 기술한다. 11장에서 사용하는 보고 기능은 `nmw` 0.6.1 에서도
같다. `nmw` 0.6.0 의 추정 함수에는 1절에 기술한 항이 빠져 있으며, `nmw` 0.6.1 에서 수정되었다.

## 참고문헌

Wang Y. Derivation of various NONMEM estimation methods. *J Pharmacokinet Pharmacodyn* 2007;34:575-593.
정오표 2008;35:249.
