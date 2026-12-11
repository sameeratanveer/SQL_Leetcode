/* LeetCode 619: Biggest Single Number

Question: Find the largest number that appears only once in the MyNumbers table. If no number appears only once, return NULL.

Table: MyNumbers

Columns: num : An integer value

Solution: */

SELECT TOP 1 num 
FROM MyNumbers 
GROUP BY num 
HAVING COUNT(*) = 1 
ORDER BY num DESC;

/* GROUP BY num groups identical numbers together.

HAVING NOT COUNT(*) > 1 filters out numbers that appear more than once, leaving only numbers that appear exactly once.

ORDER BY num DESC sorts the remaining numbers from largest to smallest.

TOP 1 returns the largest number. */
