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

end PMx.Chapter22
end
