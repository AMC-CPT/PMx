module

public import Series

public section
namespace PMx.Chapter06

/- 6 · Time-order checks after all conversions return missing values / 모든 시각 변환이 결측인 경우의 역행 검사 -/
alias missing_times := Series.missing_times
alias all_parse_failed := Series.all_parse_failed
alias reversal_control := Series.reversal_control

end PMx.Chapter06
end
