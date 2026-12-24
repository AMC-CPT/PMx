module

public import Series

public section
namespace PMx.Chapter16

/- 16.1–16.2 · Variability factors and mixture bounds / 변이 요인의 분해와 혼합 가능도의 범위 -/
alias variability_factors := Series.variability_factors
alias mixture_bounds := Series.mixture_bounds

/- 16.2 · Posterior component probability and log odds / 성분 사후확률과 로그 오즈 -/
alias mixture_responsibilities := Series.mixture_responsibilities

/-- Opposite log-scale effects cancel. -/
theorem opposite_effects (θ η : ℝ) : θ * Real.exp η * Real.exp (-η) = θ := by
  rw [← variability_factors, add_neg_cancel, Real.exp_zero, mul_one]

end PMx.Chapter16
end
