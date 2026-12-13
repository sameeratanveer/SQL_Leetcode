/*
Point72 ~2 years

Employees:
id PK
name

EmployeeUNI
id
unique_id 
(id, unique_id) PK

Write an SQL query to show the uniqueID of each user, if a user does not have a uniqueID just show NULL.
*/

SELECT
  euni.unique_id,  e.name
FROM Employees as e
LEFT JOIN EmployeeUNI as euni
ON e.id = euni.id
