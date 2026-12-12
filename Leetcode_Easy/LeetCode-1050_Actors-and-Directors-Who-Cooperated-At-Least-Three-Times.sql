/* LeetCode 1050: Actors and Directors Who Cooperated At Least Three Times

Question: Find all actor-director pairs where the actor has cooperated with the director at least three times.

Table: ActorDirector

Columns: actor_id : ID of the actor director_id : ID of the director timestamp : Unique record ID (Primary Key)

Solution: */

SELECT actor_id, director_id 
FROM ActorDirector 
GROUP BY actor_id, director_id /* Groups records by each unique actor-director combination */ 
HAVING COUNT(*) >= 3; /* Retains combinations that appear at least three times */
