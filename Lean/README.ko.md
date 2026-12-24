# 계량약리학 with NONMEM and R · Lean 4

[![Lean](https://github.com/AMC-CPT/PMx/actions/workflows/lean.yml/badge.svg)](https://github.com/AMC-CPT/PMx/actions/workflows/lean.yml) · [English](README.md)

교재에서 고른 수식과 모형의 성질을 검증했습니다. R이나 NONMEM 없이도 실행할 수 있습니다. 프로그램 구현이나 실제 자료의 적합성, 임상적 판단은 검증 범위에서 제외됩니다.

장 번호를 누르면 이 책의 Lean 파일이 열립니다. 정리 이름을 누르면 [공통 라이브러리](https://github.com/AMC-CPT/Lean/tree/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d)에서 해당 증명의 첫 줄로 이동합니다. 이 책은 10개 장에서 서로 다른 정리 25개를 참조합니다. 같은 정리를 여러 장에서 사용해도 한 번만 셉니다.

## 직접 검증하기

Elan, Git, Python 3.9 이상을 설치한 뒤 다음 명령을 실행하세요. 이미 저장소를 내려받았다면 그 안의 `Lean` 폴더에서 세 번째 줄부터 실행하세요.

```sh
git clone https://github.com/AMC-CPT/PMx.git
cd PMx/Lean
lake exe cache get
lake build
lake env python verify.py
```

Python 명령이 `python3`인 환경에서는 마지막 줄에 `lake env python3 verify.py`를 쓰세요. VS Code의 Lean 4 확장으로 이 폴더를 열면 각 단계의 증명 상태를 확인할 수 있습니다.

`alias`는 공통 정리에 장별 이름을 붙입니다. `lake build`는 교재 예제까지 컴파일하고, `verify.py`는 이름이 붙은 정리와 별칭에서 `propext`, `Classical.choice`, `Quot.sound` 이외의 공리에 의존하는지 확인합니다.

## 장별 증명

| 장 | 교재 위치 | 내용 | 공통 증명 |
|---|---|---|---|
| [6](PMx/Chapter06.lean) | 6 | 모든 시각 변환이 결측인 경우의 역행 검사 | [`missing_times`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Time.lean#L16), [`all_parse_failed`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Time.lean#L21), [`reversal_control`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Time.lean#L31) |
| [8](PMx/Chapter08.lean) | 8.1–8.3 | 개인별 농도와 혼합오차 | [`concentration_parameterization`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L92), [`individual_positive`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L13), [`proportional_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L15), [`combined_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L122) |
| [8](PMx/Chapter08.lean) | 8.5–8.8 | 농도와 속도 민감도, C² 가정에서 혼합미분 교환 | [`concentration_sensitivity`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L18), [`bateman_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L75), [`bateman_equal`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L84), [`rate_sensitivities`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L24), [`clairaut_C2`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Calculus.lean#L36) |
| [11](PMx/Chapter11.lean) | 11.1 | 잔차식의 전개 | [`proportional_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L15) |
| [13](PMx/Chapter13.lean) | 13 | 보정 순열 p값의 범위 | [`permutation_p_bounds`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L141) |
| [16](PMx/Chapter16.lean) | 16.1–16.2 | 변이 요인의 분해와 혼합 가능도의 범위 | [`variability_factors`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L35), [`mixture_bounds`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L38) |
| [17](PMx/Chapter17.lean) | 17.1–17.2 | 억제 효과, 점수 범위와 누적확률의 순서 | [`inhibitory_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L137), [`nrs_range`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L42), [`logistic_order`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L45) |
| [18](PMx/Chapter18.lean) | 18.1 | 시간 가변 turnover 모형과 농도가 0일 때의 평형 | [`turnover`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L53), [`turnover_baseline`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L65) |
| [20](PMx/Chapter20.lean) | 20.1–20.3 | 생존함수, 검열과 포아송 로그질량함수 | [`survival_model`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L78), [`censoring_likelihood`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L88), [`poisson_logpmf`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L92) |
| [21](PMx/Chapter21.lean) | 21.1 | 기준 체중에서의 절반 성숙 효과 | [`maturation_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L105) |
| [22](PMx/Chapter22.lean) | 22.2 | FO 정보행렬 기여분의 대칭성 | [`fim_symmetric`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L152) |
