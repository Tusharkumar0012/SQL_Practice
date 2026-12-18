--For every match, return the match number and a result label ('HOST_WIN', 'GUEST_WIN', or 'DRAW') based on the scores.

select m.match_num, 

case 
when m.host_team_score > m.guest_team_score then 'HOST_WIN'
when m.host_team_score < m.guest_team_score then 'GUEST_WIN'
when m.host_team_score = m.guest_team_score then 'DRAW'
end as result
from matches as m