--Identify any instances where multiple players within the same team have the same jersey number. Return the team name, jersey number, and the count of players sharing that number.

select t.name , p.jersey_no , count(*)
from players as p
join teams as t
on p.team_id = t.team_id
group by p.jersey_no , t.name
having count(*) > 1