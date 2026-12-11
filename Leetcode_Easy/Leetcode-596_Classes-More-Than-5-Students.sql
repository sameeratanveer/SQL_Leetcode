/* LeetCode 596: Classes More Than 5 Students

Question: Find all classes that have at least 5 students.

Table: Courses

Columns: 
student : Name of the student 
class : Name of the class

Solution: */

SELECT class 
FROM Courses 
GROUP BY class /* Groups all records belonging to the same class */ 
HAVING COUNT(student) >= 5; /* Returns only classes having at least 5 students */
