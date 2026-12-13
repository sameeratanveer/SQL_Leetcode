/*
Company: Roblox ~2 years

Students:
student_id int PK
student_name varchar

Subjects:
subject_name varchar

Examinations:
student_id int
subject_name varchar

Write an SQL query to find the number of times each student attended each exam.
*/

SELECT
    st.student_id,
    st.student_name,
    s.subject_name,
    COUNT(e.subject_name) AS attended_exams
FROM Students AS st
CROSS JOIN Subjects AS s
LEFT JOIN Examinations AS e
    ON st.student_id = e.student_id 
    AND s.subject_name = e.subject_name
GROUP BY st.student_id, st.student_name, s.subject_name
ORDER BY st.student_id, s.subject_name;
