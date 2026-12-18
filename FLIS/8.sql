--List the names of players born after January 1, 2000, along with their team name, home jersey color, and away jersey color.

select p.name , t.name, t.jersey_home_color , t.jersey_away_color
from players as p
join teams as t
on p.team_id = t.team_id
where p.dob > '01-01-2000'