--For each team, find the player with the highest jersey number. Return the team name, player name, and that jersey number.

--Solution 1
select  t.name, p.name ,p.jersey_no
from teams t
join players p
on t.team_id = p.team_id
where (t.team_id, p.jersey_no) in 
(
select t.team_id ,max(p.jersey_no)
from teams t
join players p
on t.team_id = p.team_id
group by t.team_id
)

--Solution 2
/*
SELECT
    t.name AS team_name,
    p.name AS player_name,
    p.jersey_no
FROM players p
JOIN teams t
    ON p.team_id = t.team_id
WHERE p.jersey_no = (
    SELECT MAX(p2.jersey_no)
    FROM players p2
    WHERE p2.team_id = p.team_id
);
*/