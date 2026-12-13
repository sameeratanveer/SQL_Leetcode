/*
Amazon ~2 years

NPV:
id
year
npv
(id,year) is PK

Queries:
id
year
(id,year) PK

Write an SQL query to find the npv of each query of the Queries table.
*/

SELECT 
  q.id, q.year, COALESCE(npv.npv) AS npv
FROM Queries as q
LEFT JOIN NPV as npv
ON q.id = npv.id AND q.year = npv.year
