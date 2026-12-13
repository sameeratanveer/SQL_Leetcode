/*
Asked in Amazon for couple of years..

Employee:
employee_id int - PK
team_id int

Write an SQL query to find the team size of each of the employees.

*/

-- calculate the team size for each team-id
WITH cte_teamsize AS(
  SELECT
    team_id, COUNT(team_id) as team_size
  FROM Employee
  GROUP BY team_id
)
SELECT 
  e.employee_id, ts.team_size
FROM Employee as e
INNER JOIN cte_teamsize as ts
ON e.team_id = ts.team_id 

-- second way: Window functions:
SELECT
  employee_id,
  COUNT(employee_id) OVER(PARTITION BY team_id ORDER BY team_id) as team_size
FROM Employee
