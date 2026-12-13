/*
Point72 ~2years

Users:
id PK
name

Rides:
id PK
user_id FK
distance

Write an SQL query to report the distance travelled by each user.

*/
SELECT
  u.id, u.name, COALESCE(SUM(r.distance),0) as travelled_distance
FROM Users AS u
LEFT JOIN AS Rides as r
ON u.id = r.user_id
GROUP BY u.id, u.name
ORDER BY travelled_distance DESC, u.name ASC
