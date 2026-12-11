# LeetCode 181 – Employees Earning More Than Their Managers
## 1. Question

Write a solution to find employees who earn more than their respective managers. Return the employee names.

## 2. Approach

Use a SELF JOIN on the Employee table to compare each employee's salary with their manager's salary.

Since both employees and managers are stored in the same table, we join the table with itself using two different aliases:

e represents the employee.
m represents the manager.

The join condition e.managerId = m.id establishes the relationship between an employee and their respective manager.

Once the employee-manager relationship is established, apply the condition e.salary > m.salary to filter employees whose salaries are greater than their managers' salaries.

An INNER JOIN is appropriate because we only need employees who have a matching manager record.

## 3. Solution
```
sql
SELECT
    e.name AS EmployeeName,
    m.name AS ManagerName,
    e.salary AS EmployeeSalary,
    m.salary AS ManagerSalary
FROM Employee AS e
INNER JOIN Employee AS m
    ON e.managerId = m.id
WHERE e.salary > m.salary;
```
## 4. Optimised Solution

The current solution is already an appropriate and efficient approach for this problem. A SELF JOIN directly establishes the employee-manager relationship without requiring additional subqueries or CTEs.

No alternative query is necessary for this problem.

Optimization insight: An index on Employee.id (typically the primary key) can help the database locate the corresponding manager record efficiently. The optimizer determines the actual join strategy based on indexes, statistics, and data distribution.
