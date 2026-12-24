module

public import Series

public section
namespace PMx.Chapter08

/- 8.1–8.3 · Individual concentrations and combined error / 개인별 농도와 혼합오차 -/
alias concentration_parameterization := Series.concentration_parameterization
alias individual_positive := Series.individual_positive
alias proportional_error := Series.proportional_error
alias combined_error := Series.combined_error

/- 8.4, 8.9–8.10 · Marginal likelihood and significant digits for nonzero relative error / 주변가능도와 0이 아닌 상대오차의 유효숫자 -/
alias marginal_likelihood := Series.marginal_likelihood
alias significant_digits := Series.significant_digits
alias iteration_digits := Series.iteration_digits

/- 8.5–8.8 · Concentration and rate sensitivities, with mixed derivatives under C² smoothness / 농도와 속도 민감도, C² 가정에서 혼합미분 교환 -/
alias concentration_sensitivity := Series.concentration_sensitivity
alias bateman_solution := Series.bateman_solution
alias bateman_equal := Series.bateman_equal
alias rate_sensitivities := Series.rate_sensitivities
alias clairaut_C2 := Series.clairaut_C2

example (F ε : ℝ) : F + F*ε - F = F*ε := by
  simp

end PMx.Chapter08
end
