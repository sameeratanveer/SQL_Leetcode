/* LeetCode 577: Employee Bonus
Question:
Find the name and bonus amount of each employee whose bonus is less than 1000. Include employees who do not have an associated bonus.
*/

SELECT e.name, 
       b.bonus -- COALESCE(b.bonus,0) as bonus
FROM Employee AS e 
LEFT JOIN Bonus AS b 
ON e.empId = b.empId 
WHERE b.bonus IS NULL -- Includes employees who don't have a bonus 
      OR b.bonus < 1000;-- Includes employees whose bonus is less than 1000
