module

public import Series

public section
namespace PMx.Chapter20

/- 20.1–20.3 · Survival, censoring and Poisson log mass / 생존함수, 검열과 포아송 로그질량함수 -/
alias survival_model := Series.survival_model
alias censoring_likelihood := Series.censoring_likelihood
alias poisson_logpmf := Series.poisson_logpmf

/- 20.1–20.2 · Constant hazard, conditional survival and integrated event density / 상수 위험률, 조건부 생존과 사건밀도의 적분 -/
alias constant_hazard := Series.constant_hazard
alias survival_ratio := Series.survival_ratio
alias event_probability := Series.event_probability

/- 20.3–20.4 · Poisson–gamma mixture and normalization for any positive real shape and mean / 양의 실수 형태모수와 평균에서 포아송–감마 혼합으로 음이항분포를 유도하고 정규화 -/
alias poisson_total := Series.poisson_total
alias count_mixture_total := Series.count_mixture_total
alias poisson_gamma_identity := Series.poisson_gamma_identity
alias nb_normalized := Series.nb_normalized

/- 20.4 · Negative binomial mass, log formula, recurrence and geometric special case / 음이항 확률질량, 로그 식, 점화식과 기하분포 특수 경우 -/
alias nb_positive := Series.nb_positive
alias nb_logpmf := Series.nb_logpmf
alias nb_successor := Series.nb_successor
alias nb_geometric := Series.nb_geometric
alias nb_geometric_normalized := Series.nb_geometric_normalized

/- 20.4 · Size-biased identity, mean, factorial second moment and variance / 크기 편향 관계식과 평균, 이차 계승적률, 분산 -/
alias nb_size_bias := Series.nb_size_bias
alias nb_mean := Series.nb_mean
alias nb_factorial_moment := Series.nb_factorial_moment
alias nb_variance := Series.nb_variance

/-- Event probability over a fixed interval for constant hazard. -/
theorem constant_event_probability {h t : ℝ} (hh : 0 ≤ h) (ht : 0 ≤ t) :
    (∫ u in (0:ℝ)..t, h*Series.decay h u) = 1-Series.decay h t := by
  have he := event_probability (h := fun _ => h) continuous_const (fun _ => hh) ht
  simpa only [constant_hazard] using he

/-- The mean remains fixed while the variance decreases with increasing shape. -/
theorem dispersion_order {m r s : ℝ} (hm : 0 < m) (hr : 0 < r) (h : r < s) :
    m < m+m^2/s ∧ m+m^2/s < m+m^2/r :=
  ⟨lt_add_of_pos_right _ (div_pos (by positivity) (hr.trans h)),
   add_lt_add_right (div_lt_div_of_pos_left (by positivity) hr h) _⟩

open Filter
open scoped Topology

theorem dispersion_limit (m : ℝ) :
    Tendsto (fun r : ℝ => m+m^2/r) atTop (𝓝 m) := by
  simpa using (tendsto_const_nhds (x := m)).add
    ((tendsto_const_nhds (x := m^2)).div_atTop (tendsto_id (α := ℝ)))

end PMx.Chapter20
end
