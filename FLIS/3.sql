
select name , sum(host_team_score) as GF , sum(guest_team_score) as GA, (sum(host_team_score) - sum(guest_team_score)) as GD

from
(

(select t.name, t.team_id , m.host_team_score , m.guest_team_score
from teams as t
join matches as m
on t.team_id = m.host_team_id)

union 

(select t.name, t.team_id , m.guest_team_score , m.host_team_score
from teams as t
join matches as m
on t.team_id = m.guest_team_id)

) 

group by name
order by (sum(host_team_score) - sum(guest_team_score)) desc




/*
SELECT t.name, SUM(stats.gf) AS GF, SUM(stats.ga) AS GA, SUM(stats.gf) - SUM(stats.ga) AS GD FROM teams t JOIN (SELECT host_team_id AS tid, host_team_score AS gf, guest_team_score AS ga FROM matches UNION ALL SELECT guest_team_id AS tid, guest_team_score AS gf, host_team_score AS ga FROM matches) stats ON t.team_id = stats.tid GROUP BY t.team_id, t.name ORDER BY GD DESC;
*/