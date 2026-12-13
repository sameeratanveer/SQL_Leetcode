/*
Twitch ~2 years

Sessions:
session_id PK
duration

You want to know how long a user visits your application.You decided to create bins of minutes
"[0-5>", "[5-10>", "[10-15>" and "15 or more" and count the number of sessions on it 

0-5 mins == 0-300 sec
5-10 mins = 300-600sec
10-15 mins = 600-900sec
15> mins = 900 > sec

Write an SQL query to report (bin, total)
*/
WITH bins as(
  SELECT '[0-5>' AS bin
  UNION ALL
  SELECT '[5-10>' AS bin
  UNION ALL
  SELECT '[10-15>' AS bin
  UNION ALL
  SELECT '15 or more' AS bin
),
bins_cat AS (
  SELECT
    session_id,
    duration,
    CASE WHEN duration BETWEEN 0 AND 299 THEN '[0-5>'
         WHEN duration BETWEEN 300 AND 599 THEN '[5-10>'
         WHEN duration BETWEEN 600 AND 899 THEN '[10-15>'
         ELSE '15 or more'
    END AS bin
  FROM Sessions
)
SELECT 
  b.bin,
  COALESCE(COUNT(bc.bin), 0) AS total
FROM bins AS b
LEFT JOIN bins_cat AS bc
ON b.bin = bc.bin
GROUP BY b.bin

  
