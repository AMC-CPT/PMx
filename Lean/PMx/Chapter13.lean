module

public import Series

public section
namespace PMx.Chapter13

/- 13 · Bounds of the corrected permutation p-value only / 보정 순열 p값의 범위 -/
alias permutation_p_bounds := Series.permutation_p_bounds

/-- With 999 permutations the corrected p-value is at least 0.001. -/
theorem lower_bound_999 {r : ℕ} (h : r ≤ 999) :
    1/1000 ≤ ((r:ℝ) + 1)/1000 := by
  have h' := (permutation_p_bounds h).1
  norm_num at h'
  exact h'

end PMx.Chapter13
end
