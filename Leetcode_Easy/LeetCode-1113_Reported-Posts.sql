/* LeetCode 1113: Reported Posts

Question: Find the number of reports received for each report reason on July 4, 2019.

Table: Actions

Columns: user_id : ID of the user post_id : ID of the post action_date : Date when the action occurred action : Action performed by the user extra : Additional information, such as the report reason

Solution: */

SELECT
    extra AS report_reason,
    COUNT(DISTINCT post_id) AS report_count
FROM Actions
WHERE action_date = '2019-07-04'
  AND action = 'report'
  AND extra IS NOT NULL
GROUP BY extra;
