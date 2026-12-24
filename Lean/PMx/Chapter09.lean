module

public import Series

public section
namespace PMx.Chapter09

/- 9.1–9.2 · Exact normal mean case and the finite-sample likelihood-ratio identity / 정규평균 특수 경우의 분포와 유한표본 가능도비 항등식 -/
alias known_variance_lr := Series.known_variance_lr
alias normal_lr_chi_square := Series.normal_lr_chi_square
alias normal_mean_lr := Series.normal_mean_lr

/- 9.1 · Wilks theorem for a regular local chart with q tested coordinates / 일반 Wilks 정리와 자유도 q의 카이제곱 극한 -/
alias wilks_lan := Series.wilks_lan
alias wilks_iid_lan := Series.wilks_iid_lan
alias wilks_of_curvature := Series.wilks_of_curvature
alias wilks_iid := Series.wilks_iid

/- 9.1 · Likelihood suprema, local maximization and the error bound / 가능도 상한과 국소 최대화, 근사 오차 상계 -/
alias lr_at_peaks := Series.lr_at_peaks
alias complete_score_square := Series.complete_score_square
alias score_maximum := Series.score_maximum
alias wilks_sandwich := Series.wilks_sandwich

/- 9.1 · Score tightness, convergence of the remainder and the limiting law / 점수의 확률적 유계성, 나머지항의 수렴과 극한분포 -/
alias score_tail := Series.score_tail
alias wilks_approximation := Series.wilks_approximation
alias independent_normal_squares := Series.independent_normal_squares

/- 9.1 · Uniform directional second derivatives give a local quadratic expansion / 방향별 이차미분의 균일한 수렴에서 국소 이차근사 유도 -/
alias quadratic_form := Series.quadratic_form
alias second_order_bound := Series.second_order_bound
alias curvature_to_quadratic := Series.curvature_to_quadratic
alias lan_from_information := Series.lan_from_information

/- 9.1 · Localization of both maxima for continuous concave log likelihoods / 연속이고 오목한 로그가능도에서 두 최대점의 위치 제어 -/
alias coord_energy_bound := Series.coord_energy_bound
alias quadratic_coercive := Series.quadratic_coercive
alias concave_peaks := Series.concave_peaks
alias localization_from_concavity := Series.localization_from_concavity

/- 9.1 · Multivariate CLT and independent standard normal tested coordinates / 다변량 중심극한정리와 검정 좌표의 독립 표준정규 극한 -/
alias tested_coordinate_law := Series.tested_coordinate_law
alias tested_coordinate_independence := Series.tested_coordinate_independence
alias score_clt := Series.score_clt

/- 9.1 · Upper-tail rejection probabilities and asymptotic size / 상측 기각확률과 검정의 점근 유의수준 -/
alias chi_continuity := Series.chi_continuity
alias chi_event_limit := Series.chi_event_limit
alias wilks_rejection_limit := Series.wilks_rejection_limit
alias wilks_level := Series.wilks_level

/- 9.1 · Worked example from the sums of squared residuals in a location model / 잔차제곱합에서 가능도비 극한까지 유도한 다변량 위치 모형 예제 -/
alias location_expansion := Series.location_expansion
alias quadratic_lr := Series.quadratic_lr
alias location_lr := Series.location_lr
alias location_wilks := Series.location_wilks

end PMx.Chapter09
end
