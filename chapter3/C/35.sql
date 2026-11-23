/*
Count instructors in each department; show only departments with at least 3 instructors.
*/

SELECT dept_name, count(ID) As total_instructor FROM instructor
GROUP BY dept_name
HAVING total_instructor >= 3;
