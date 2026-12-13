/*
Amazon ~2 years

Departments:
id
name

Students:
id
name
department_id

write an sql query to find the id and the names of all the students who are enrolled in departments that no longer exists.
*/

SELECT
  id, name
FROM Students 
WHERE department_id NOT IN(
  SELECT id 
  FROM Departments
)

-- or
SELECT
  s.id, s.name
FROM Students AS st
LEFT JOIN Departments AS d
ON st.department_id = d.id
WHERE d.name IS NULL
