/*
Whole Foods market -~2 years...

Orders:
order_id
order_date
customer_id
invoice

write an SQL query to find the number of unique orders and the number of unique customers 
with invoices > 20 for each different month.

*/

SELECT
  SUBSTRING(order_date, 1, 7) AS month,
  COUNT(DISTINCT order_id) as unique_orders,
  COUNT(DISTINCT customer_id) as unique_customers
FROM Orders
WHERE inovice > 20
GROUP BY SUBSTRING(order_date, 1, 7)
