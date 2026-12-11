/* LeetCode 584: Find Customer Referee
Question: Find the names of customers who are not referred by the customer with ID 2.

Table: Customer 
Columns: 
id : Unique customer ID 
name : Customer's name 
referee_id : ID of the customer who referred them (NULL if not referred by anyone)
*/

SELECT name 
FROM Customer 
WHERE referee_id <> 2 -- Excludes customers referred by customer ID 2 
  OR referee_id IS NULL; -- Includes customers who have no referee
