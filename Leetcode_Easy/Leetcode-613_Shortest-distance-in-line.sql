/* LeetCode 613: Shortest Distance in a Line

Question: Find the shortest distance between any two points in the Point table.

Table: Point

Columns: x : X-coordinate of a point (Primary Key)

Solution:*/

SELECT TOP 1 p1.x - p2.x AS shortest 
FROM Point AS p1 
INNER JOIN Point AS p2 
ON p1.x > p2.x 
ORDER BY shortest ASC;

/* Optimisation: Using p1.x > p2.x instead of p1.x <> p2.x avoids generating reverse pairs and ensures that all calculated differences are positive. */
