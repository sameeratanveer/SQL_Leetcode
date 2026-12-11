/* LeetCode 627: Swap Salary

Question: Swap all 'm' and 'f' values in the sex column using a single UPDATE statement.

Table: Salary

Columns: id : Unique employee ID name : Employee's name sex : Employee's gender ('m' or 'f') salary : Employee's salary

Solution: */

UPDATE Salary 
SET sex = CASE WHEN sex = 'm' THEN 'f' ELSE 'm' END;

/* CASE checks the current value of sex.

If sex is 'm', it updates the value to 'f'. Otherwise, it updates the value to 'm'.

The UPDATE statement modifies all rows in the table. */
