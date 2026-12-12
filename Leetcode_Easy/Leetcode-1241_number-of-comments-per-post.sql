/*
Leetcode 1241: Number of comments per post.

Each row can be a post or comment on the post.
parent_id is null for posts
parent_id for comments is sub_id for another post in the table.

Write an SQL query to find the number of comments per post. The result table should contain post_id and its corresponding number_of_comments

The submissions table may contain duplicate comments. You should count the number of unique comments per post.
The result table should be ordered by post_id in ascending order.
*/

WITH CTE AS (
SELECT
  parent_id,
  COUNT(DISTINCT sub_id) AS number_of_comments
FROM Submissions
WHERE parent_id IS NOT NULL
GROUP BY parent_id
),
CTE2 AS(
SELECT 
  DISTINCT sub_id AS post_id
FROM Submissions
WHERE parent_id IS NULL
)
SELECT
  posts_id,
  COALESCE(number_of_comments, 0) AS number_of_comments
FROM CTE2 
LEFT JOIN CTE 
ON CTE2.post_id = CTE.parent_id
ORDER BY post_id;
