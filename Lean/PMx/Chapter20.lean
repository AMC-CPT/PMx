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

/- 20.4 · Negative binomial mass, log formula, recurrence and geometric special case / 음이항 확률질량, 로그 식, 점화식과 기하분포 특수 경우 -/
alias nb_positive := Series.nb_positive
alias nb_logpmf := Series.nb_logpmf
alias nb_successor := Series.nb_successor
alias nb_geometric := Series.nb_geometric
alias nb_geometric_normalized := Series.nb_geometric_normalized

/-- Event probability over a fixed interval for constant hazard. -/
theorem constant_event_probability {h t : ℝ} (hh : 0 ≤ h) (ht : 0 ≤ t) :
    (∫ u in (0:ℝ)..t, h*Series.decay h u) = 1-Series.decay h t := by
  have he := event_probability (h := fun _ => h) continuous_const (fun _ => hh) ht
  simpa only [constant_hazard] using he

end PMx.Chapter20
end
