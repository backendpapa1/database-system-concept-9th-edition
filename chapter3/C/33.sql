/*
Find the average salary for each department. Display dept_name and avg_salary.
*/

SELECT dept_name, AVG(salary) AS avg_salary FROM instructor
GROUP BY dept_name;
