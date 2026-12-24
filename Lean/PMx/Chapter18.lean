module

public import Series

public section
namespace PMx.Chapter18

/- 18.1 · Time-varying turnover and the zero-input equilibrium / 시간 가변 turnover 모형과 농도가 0일 때의 평형 -/
alias turnover := Series.turnover
alias turnover_baseline := Series.turnover_baseline

/- 18.1 · Turnover solution under constant concentration / 일정한 농도에서 생성·소실 모형의 해 -/
alias turnover_constant := Series.turnover_constant

end PMx.Chapter18
end
