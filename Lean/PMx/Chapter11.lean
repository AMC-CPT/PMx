module

public import Series

public section
namespace PMx.Chapter11

/- 11.1 · Residual algebra / 잔차식의 전개 -/
alias proportional_error := Series.proportional_error

/- 11.2 · Shrinkage bounds, scaling and negative values / 수축률의 범위, 척도 불변성과 음의 수축률 -/
alias shrinkage_limits := Series.shrinkage_limits
alias shrinkage_scale := Series.shrinkage_scale
alias residual_shrinkage := Series.residual_shrinkage

end PMx.Chapter11
end
