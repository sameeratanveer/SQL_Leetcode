
/*
LeetCode 1211: Queries Quality and Percentage

Table: Queries

Columns:
- query_name (VARCHAR)
- result (VARCHAR)
- position (INT)
- rating (INT)

Problem:
Find the quality and poor query percentage for each query_name.

1. Quality: The average of rating / position.
2. Poor query percentage: The percentage of queries with a rating less than 3.

Return:
- query_name
- avg_ratio (rounded to 2 decimal places)
- quality_percentage (rounded to 2 decimal places)
*/

WITH cte AS (
    SELECT 
        query_name,
        rating / position AS ratio,
        CASE 
            WHEN rating < 3 THEN 1 
            ELSE 0 
        END AS quality_flag
    FROM Queries
)
SELECT
    query_name,
    ROUND(AVG(ratio), 2) AS avg_ratio,
    ROUND(SUM(quality_flag) * 100.0 / COUNT(*), 2) AS quality_percentage
FROM cte
GROUP BY query_name;
