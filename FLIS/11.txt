--Retrieve the names and dates of birth of the youngest and oldest referees, labeling them as 'Youngest' and 'Oldest' respectively.
select YO.name , YO.dob , YO.AGE
from
(
    (
    select * , 'Oldest' as AGE
    from referees as rfmin
    order by rfmin.dob asc
    limit 1
    )
    union
    (
    select * , 'Youngest' as AGE
    from referees as rfmax
    order by rfmax.dob desc
    limit 1
    )
) as YO