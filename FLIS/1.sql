--List the match date, host team name, host team score, guest team name, and guest team score for all matches, ordered by the match date in descending order.
select matches.match_date, host_teams.name , matches.host_team_score, guest_teams.name, matches.guest_team_score

from matches 
join teams as host_teams
on matches.host_team_id = host_teams.team_id 

join teams as guest_teams
on matches.guest_team_id = guest_teams.team_id

order by matches.match_date desc


/*
SELECT m.match_date, h.name AS host_name, m.host_team_score, g.name AS guest_name, m.guest_team_score 
FROM matches m 
JOIN teams h 
ON m.host_team_id = h.team_id 
*/