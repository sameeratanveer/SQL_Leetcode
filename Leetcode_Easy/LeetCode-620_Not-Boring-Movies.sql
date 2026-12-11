/* LeetCode 620: Not Boring Movies

Question: Find movies with an odd-numbered ID that are not boring. Sort the results by rating in descending order.

Table: Cinema

Columns: id : Unique movie ID movie : Name of the movie description : Description of the movie rating : Movie rating

Solution: */

SELECT *
FROM Cinema 
WHERE description <> 'boring' /* Excludes movies with a boring description */ 
AND (id % 2) = 1 /* Checks whether the movie ID is odd */ 
ORDER BY rating DESC; /* Displays movies from highest to lowest rating */
