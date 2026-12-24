# 계량약리학 with NONMEM and R · Lean 4

[![Lean](https://github.com/AMC-CPT/PMx/actions/workflows/lean.yml/badge.svg)](https://github.com/AMC-CPT/PMx/actions/workflows/lean.yml) · [English](README.md)

음이항 로그확률과 기하분포 특수 경우, 생존확률과 스칼라 반응의 정보량을 다룹니다. 식 9.1은 분산을 아는 정규평균 검정에서 정확한 분포를 보였습니다. 일반적인 점근 수렴은 남아 있습니다. 검증 대상은 수학적 명제이며 R이나 NONMEM 구현, 임상적 판단은 별도 검토가 필요합니다.

장 번호를 누르면 이 책의 Lean 파일이 열립니다. 정리 이름을 누르면 [공통 라이브러리](https://github.com/AMC-CPT/Lean/tree/7cd978cf9fb96d4bd196402e87c836b3452c4e54)에서 해당 증명의 첫 줄로 이동합니다. 이 책은 12개 장에서 서로 다른 정리 53개를 참조합니다. 같은 정리를 여러 장에서 사용해도 한 번만 셉니다.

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
| [6](PMx/Chapter06.lean) | 6 | 모든 시각 변환이 결측인 경우의 역행 검사 | [`missing_times`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Time.lean#L16), [`all_parse_failed`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Time.lean#L21), [`reversal_control`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Time.lean#L31) |
| [8](PMx/Chapter08.lean) | 8.1–8.3 | 개인별 농도와 혼합오차 | [`concentration_parameterization`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PK.lean#L92), [`individual_positive`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L13), [`proportional_error`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L15), [`combined_error`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Likelihood.lean#L122) |
| [8](PMx/Chapter08.lean) | 8.4, 8.9–8.10 | 주변가능도와 0이 아닌 상대오차의 유효숫자 | [`marginal_likelihood`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L13), [`significant_digits`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L24), [`iteration_digits`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L30) |
| [8](PMx/Chapter08.lean) | 8.5–8.8 | 농도와 속도 민감도, C² 가정에서 혼합미분 교환 | [`concentration_sensitivity`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L18), [`bateman_solution`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PK.lean#L75), [`bateman_equal`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PK.lean#L84), [`rate_sensitivities`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L24), [`clairaut_C2`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Calculus.lean#L36) |
| [9](PMx/Chapter09.lean) | 9.1–9.2 | 정규평균 특수 경우의 분포와 유한표본 가능도비 항등식 | [`known_variance_lr`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Inference.lean#L94), [`normal_lr_chi_square`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/NormalSample.lean#L70), [`normal_mean_lr`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Inference.lean#L74) |
| [11](PMx/Chapter11.lean) | 11.1 | 잔차식의 전개 | [`proportional_error`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L15) |
| [11](PMx/Chapter11.lean) | 11.2 | 수축률의 범위, 척도 불변성과 음의 수축률 | [`shrinkage_limits`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L35), [`shrinkage_scale`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L43), [`residual_shrinkage`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L46) |
| [13](PMx/Chapter13.lean) | 13 | 보정 순열 p값의 범위 | [`permutation_p_bounds`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Foundations.lean#L141) |
| [16](PMx/Chapter16.lean) | 16.1–16.2 | 변이 요인의 분해와 혼합 가능도의 범위 | [`variability_factors`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L35), [`mixture_bounds`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L38) |
| [16](PMx/Chapter16.lean) | 16.2 | 성분 사후확률과 로그 오즈 | [`mixture_responsibilities`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L53) |
| [17](PMx/Chapter17.lean) | 17.1–17.2 | 억제 효과, 점수 범위와 누적확률의 순서 | [`inhibitory_half`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Foundations.lean#L137), [`nrs_range`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L42), [`logistic_order`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L45) |
| [17](PMx/Chapter17.lean) | 17.1–17.2 | 초기 평점, 단조성, 순서형 범주의 확률과 로짓 | [`nrs_initial`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L68), [`nrs_monotone`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L72), [`ordinal_categories`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L77), [`logit_recovery`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L86) |
| [18](PMx/Chapter18.lean) | 18.1 | 시간 가변 turnover 모형과 농도가 0일 때의 평형 | [`turnover`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L53), [`turnover_baseline`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L65) |
| [18](PMx/Chapter18.lean) | 18.1 | 일정한 농도에서 생성·소실 모형의 해 | [`turnover_constant`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L95) |
| [20](PMx/Chapter20.lean) | 20.1–20.3 | 생존함수, 검열과 포아송 로그질량함수 | [`survival_model`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L78), [`censoring_likelihood`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L88), [`poisson_logpmf`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L92) |
| [20](PMx/Chapter20.lean) | 20.1–20.2 | 상수 위험률, 조건부 생존과 사건밀도의 적분 | [`constant_hazard`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L104), [`survival_ratio`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L107), [`event_probability`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L113) |
| [20](PMx/Chapter20.lean) | 20.4 | 음이항 확률질량, 로그 식, 점화식과 기하분포 특수 경우 | [`nb_positive`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L16), [`nb_logpmf`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L23), [`nb_successor`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L35), [`nb_geometric`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L45), [`nb_geometric_normalized`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L49) |
| [21](PMx/Chapter21.lean) | 21.1 | 기준 체중에서의 절반 성숙 효과 | [`maturation_half`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L105) |
| [21](PMx/Chapter21.lean) | 21.1 | 체중 보정 후 성숙 모형의 범위 | [`maturation_bounds`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L127) |
| [22](PMx/Chapter22.lean) | 22.1–22.2 | 포아송 정보량과 스칼라 반응의 정보량 비음성 | [`poisson_score`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L57), [`poisson_information`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L67), [`scalar_information`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L74), [`design_information`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/Counts.lean#L81) |
| [22](PMx/Chapter22.lean) | 22.2 | FO 정보행렬 기여분의 대칭성 | [`fim_symmetric`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMx.lean#L152) |
| [24](PMx/Chapter24.lean) | 24.1 | 수축률이 단위구간을 벗어나는 조건 | [`shrinkage_limits`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L35), [`residual_shrinkage`](https://github.com/AMC-CPT/Lean/blob/7cd978cf9fb96d4bd196402e87c836b3452c4e54/Series/PMModels.lean#L46) |
