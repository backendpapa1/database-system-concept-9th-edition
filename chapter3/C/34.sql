/*
Find total salary paid by each department; show only departments with total salary greater than 100000.
*/

SELECT dept_name, SUM(salary) as total_salary FROM instructor
GROUP BY dept_name
HAVING total_salary > 100000;
