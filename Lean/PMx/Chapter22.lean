module

public import Series

public section
namespace PMx.Chapter22

/- 22.1–22.2 · Poisson information and nonnegativity in the scalar response case / 포아송 정보량과 스칼라 반응의 정보량 비음성 -/
alias poisson_score := Series.poisson_score
alias poisson_information := Series.poisson_information
alias scalar_information := Series.scalar_information
alias design_information := Series.design_information

/- 22.2 · Symmetry of the FO information contribution / FO 정보행렬 기여분의 대칭성 -/
alias fim_symmetric := Series.fim_symmetric

/- 22.2 · Gram representation for matrix-valued covariance derivatives / 공분산의 도함수가 대칭일 때 정보행렬을 두 그람 행렬의 합으로 표현 -/
alias precision_factor := Series.precision_factor
alias trace_gram := Series.trace_gram
alias information_gram := Series.information_gram

/- 22.2 · Positive semidefiniteness of a subject’s information matrix and the sum over subjects / 대상자별 정보행렬과 그 합의 양의 준정부호성 -/
alias gram_psd := Series.gram_psd
alias information_psd := Series.information_psd
alias design_psd := Series.design_psd

/-- More subjects add a positive semidefinite information increment. -/
theorem information_increment {n p : Type*} [Fintype n]
    (W : Matrix n n ℝ) (hw : W.PosSemidef)
    (u : p → n → ℝ) (A : p → Matrix n n ℝ) (ha : ∀ k, (A k).transpose = A k)
    (I : Matrix p p ℝ) :
    (I + Series.informationMatrix W u A - I).PosSemidef := by
  rw [add_sub_cancel_left]
  exact Series.information_psd hw u A ha

end PMx.Chapter22
end
