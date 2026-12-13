/*
Table: Prices
product_id int
start_date date
end_date date
price int

Tables: UnitsSold
product_id int
purchase_date date
units int

Question:
Write an SQL query to find the average selling price for each product. average_price should be rounded to 2 decimal places.
*/

SELECT 
  product_id, ROUND(SUM(p.price * u.units)/SUM(units),2) as average_price
FROM Prices as p
INNER JOIN UnitsSold as u
ON p.product_id = u.product_id AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY product_id;
