--List the names of all managers, their team names, and the number of years they have been managing that team (calculated relative to the current date).

select m.name as manager_name , t.name as team_name , (CURRENT_DATE - m.since)/365 as manager_since
from teams as t
join managers as m
on t.team_id = m.team_id
