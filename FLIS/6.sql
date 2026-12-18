--List the names of referees who have served as the main referee in at least two matches.


SELECT r.name 
FROM referees r 
JOIN match_referees mr 
ON r.referee_id = mr.referee 
GROUP BY r.referee_id, r.name 
HAVING COUNT(mr.match_num) >= 2;