/*
startup ~2 years

Activities:
sell_date
product
no PK..

Write an SQL query to find for each date the number of different products sold and their names.

The sold products names for each date should be sorted lexicographically.

*/
WITH distinct_activities AS (
    SELECT DISTINCT sell_date, product
    FROM Activities
) -- because distinct product and their names.
SELECT
    sell_date,
    COUNT(product) AS num_sold,
    STRING_AGG(product, ',') WITHIN GROUP (ORDER BY product ASC) AS products
FROM distinct_activities
GROUP BY sell_date
ORDER BY sell_date;
