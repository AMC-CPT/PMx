module

public import Series

public section
namespace PMx.Chapter17

/- 17.1–17.2 · Inhibitory effect, NRS range and ordered cumulative probabilities / 억제 효과, 점수 범위와 누적확률의 순서 -/
alias inhibitory_half := Series.inhibitory_half
alias nrs_range := Series.nrs_range
alias logistic_order := Series.logistic_order

example {K : ℝ} (h : 0 < K) (B : ℝ) : B - B*K/(K+K) = B/2 := by
  rw [inhibitory_half B B K h]
  ring

end PMx.Chapter17
end
