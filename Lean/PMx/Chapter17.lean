module

public import Series

public section
namespace PMx.Chapter17

/- 17.1–17.2 · Inhibitory effect, NRS range and ordered cumulative probabilities / 억제 효과, 점수 범위와 누적확률의 순서 -/
alias inhibitory_half := Series.inhibitory_half
alias nrs_range := Series.nrs_range
alias logistic_order := Series.logistic_order

/- 17.1–17.2 · Initial rating, monotonicity, ordinal category probabilities and logit / 초기 평점, 단조성, 순서형 범주의 확률과 로짓 -/
alias nrs_initial := Series.nrs_initial
alias nrs_monotone := Series.nrs_monotone
alias ordinal_categories := Series.ordinal_categories
alias logit_recovery := Series.logit_recovery

example {K : ℝ} (h : 0 < K) (B : ℝ) : B - B*K/(K+K) = B/2 := by
  rw [inhibitory_half B B K h]
  ring

end PMx.Chapter17
end
