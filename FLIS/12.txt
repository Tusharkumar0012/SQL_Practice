/*
Solution 1

select referees.name, COALESCE(referee,0), COALESCE(assistant_referee_1,0), COALESCE(assistant_referee_2,0), COALESCE(fourth_referee,0)
FROM referees
join
(
select *
from 
(
select referee as rid , count(*) as referee
from match_referees
group by referee
)
natural left join 
(
select assistant_referee_1 as rid, count(*) as assistant_referee_1
from match_referees
group by assistant_referee_1
)
natural left join 
(
select assistant_referee_2 as rid, count(*) as assistant_referee_2
from match_referees
group by assistant_referee_2
)
natural left join 
(
select fourth_referee as rid, count(*) as fourth_referee
from match_referees
group by fourth_referee
)
)on referees.referee_id = rid

*/

--Solution 2
SELECT
    r.name,

    SUM(CASE
        WHEN mr.referee = r.referee_id THEN 1
        ELSE 0
    END) AS main_referee,

    SUM(CASE
        WHEN mr.assistant_referee_1 = r.referee_id THEN 1
        ELSE 0
    END) AS assistant_referee_1,

    SUM(CASE
        WHEN mr.assistant_referee_2 = r.referee_id THEN 1
        ELSE 0
    END) AS assistant_referee_2,

    SUM(CASE
        WHEN mr.fourth_referee = r.referee_id THEN 1
        ELSE 0
    END) AS fourth_referee

FROM referees r
LEFT JOIN match_referees mr
    ON r.referee_id IN (
        mr.referee,
        mr.assistant_referee_1,
        mr.assistant_referee_2,
        mr.fourth_referee
    )
GROUP BY r.referee_id, r.name;
