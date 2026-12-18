--Find the name of the manager managing the team with the highest Goal Difference (GF - GA).

/*
select managers.name
from managers 
join
(select mm.team_id, sum(gf)-sum(ga)
from

(select m.team_id, m.host_team_score as gf, m.guest_team_score as ga
from matches as m

union

select m.team_id, m.guest_team_score as gf, m.host_team_score as ga
from matches as m) as mm

group by mm.team_id
order by sum(gf)-sum(ga) desc
limit 1) as GoalDiff
on managers.team_id = GoalDiff.team_id
*/


SELECT managers.name
FROM managers
JOIN (
    SELECT mm.team_id,
           SUM(mm.gf) - SUM(mm.ga) AS GD
    FROM (
        -- Host team
        SELECT
            m.host_team_id AS team_id,
            m.host_team_score AS gf,
            m.guest_team_score AS ga
        FROM matches AS m

        UNION ALL

        -- Guest team
        SELECT
            m.guest_team_id AS team_id,
            m.guest_team_score AS gf,
            m.host_team_score AS ga
        FROM matches AS m
    ) AS mm
    GROUP BY mm.team_id
    ORDER BY GD DESC
    LIMIT 1
) AS GoalDiff
ON managers.team_id = GoalDiff.team_id;
