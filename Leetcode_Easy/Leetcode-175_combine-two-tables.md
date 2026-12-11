# LeetCode 175 – Combine Two Tables
## 1. Question

Write a solution to report the first name, last name, city, and state of each person. If a person does not have an associated address, the city and state should be returned as NULL.

## 2. Approach

Use a LEFT JOIN to combine the Person and Address tables using personId as the common column.

A LEFT JOIN ensures that all records from the Person table are retained, even when there is no corresponding record in the Address table.

If a matching personId exists, retrieve the corresponding city and state.
If no matching address exists, the city and state columns return NULL.

This ensures that no person is excluded from the final result due to a missing address.

## 3. Solution:
```
sql
SELECT 
    p.firstName,
    p.lastName,
    a.city,
    a.state
FROM Person AS p
LEFT JOIN Address AS a
    ON p.personId = a.personId;
```
## 4. Optimised Solution

The current solution is already optimal for the given problem. No alternative query is necessary.

A LEFT JOIN directly satisfies the requirement of retaining every person, including those without an associated address. Rewriting this query using alternative constructs would not provide a meaningful performance improvement.

Optimization insight: The database optimizer determines the most suitable join execution strategy based on available indexes, table statistics, and data distribution.
