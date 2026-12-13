/*
Asked in company: Point72 few times.
Countries: 
country_id int PK
country_name varchar

Weather:
country_id int
weather_state int
day date
(country_id, day) is PK

Write an SQL query to find the type of weather in each country for November 2019.
Type of weather is:
COLD if the average weather_state is less than or equal to 15
HOT if >= 25 
and WARM otherwise

*/
SELECT
  c.country_name,
  CASE WHEN AVG(w.weather_state) <= 15 THEN 'COLD' 
       WHEN AVG(w.weather_state) >= 25 THEN 'HOT'
       ELSE 'WARM'
  END as type_weather
FROM Countries as c
INNER JOIN Weather as w
ON c.country_id = w.country_id AND YEAR(day) = 2019 AND MONTH(day) = 11
GROUP BY c.country_name
