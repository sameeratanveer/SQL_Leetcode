/* LeetCode 182: Duplicate Emails

Question: 
Write a solution to find all emails that appear more than once in the Person table. 
You may assume that the email field is not NULL.
*/
-- Solution:

SELECT email AS duplicate_email 
FROM Person 
GROUP BY email -- Groups records having the same email together 
HAVING COUNT(email) > 1; -- Keeps only those email groups that appear more than once
