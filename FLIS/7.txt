--Count the number of teams located in each city. Return the city name and the team count, ordered by the count in descending order.
select teams.city, count(teams.city)
from teams
group by teams.city
