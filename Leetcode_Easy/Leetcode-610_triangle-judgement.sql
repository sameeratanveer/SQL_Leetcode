/* LeetCode 610: Triangle Judgement

Question: Determine whether the three given side lengths can form a triangle. Return 'Yes' if they can form a triangle, otherwise return 'No'.

Table: Triangle

Columns: x : Length of the first side y : Length of the second side z : Length of the third side

Solution: */

SELECT 
  x, 
  y, 
  z, 
  CASE 
    WHEN 
      x + y > z AND y + z > x AND x + z > y 
    THEN 'Yes' 
    ELSE 'No' 
  END AS triangle 
FROM Triangle;
