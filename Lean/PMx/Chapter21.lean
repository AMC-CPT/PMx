module

public import Series

public section
namespace PMx.Chapter21

/- 21.1 · Half maturation at the reference weight / 기준 체중에서의 절반 성숙 효과 -/
alias maturation_half := Series.maturation_half

example {K : ℝ} (h : 0 < K) (H : ℝ) :
    (2:ℝ) * ((70:ℝ)/70)^(0.75:ℝ) * (K^H / (K^H + K^H)) = 1 := by
  rw [maturation_half h]
  norm_num

end PMx.Chapter21
end
