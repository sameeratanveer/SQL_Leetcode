/*LeetCode 183: Customers Who Never Order
Question: Find all customers who have never placed an order.
*/

SELECT 
    c.name AS customers 
FROM customers AS c 
LEFT JOIN orders AS o -- Retains all customers, including those who haven't placed any orders.
ON c.id = o.customerId 
WHERE o.id IS NULL; -- Filters customers who have no matching record in the Orders table

/* Alternative solution : NOT EXISTS
SELECT
  c.name as customers
FROM customers as c
WHERE NOT EXISTS(
  SELECT 1
  FROM orders as o
  WHERE c.id = o.customerId
);
*/
