--Retrieve the match number, date, host team name, guest team name, and total goals (sum of host and guest scores) for the top 3 matches with the highest total goals.

select m.match_num, m.match_date, ht.name, gt.name, (m.host_team_score + m.guest_team_score) as total_goals 

from matches as m
join teams as ht
on m.host_team_id = ht.team_id
join teams as gt
on m.guest_team_id = gt.team_id

order by m.host_team_score + m.guest_team_score desc

limit 3