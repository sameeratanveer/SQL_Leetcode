/* LeetCode 586: Customer Placing the Largest Number of Orders
Question: 
Find the customer_number of the customer who has placed the largest number of orders.

Table: Orders 
Columns: 
order_number : Unique order ID 
customer_number : ID of the customer who placed the order
*/

SELECT TOP 1 customer_number 
FROM Orders 
GROUP BY customer_number -- Groups all orders belonging to the same customer 
ORDER BY COUNT(*) DESC; -- Sorts customers by order count, highest first
