/*
Find departments whose average instructor salary is greater than 60000. Use GROUP BY and HAVING.
*/

SELECT dept_name, AVG(salary) AS avg_salary FROM instructor
GROUP BY dept_name
HAVING avg_salary > 60000;
