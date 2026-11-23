/*
Find the average salary per department, considering only instructors with salary greater than 40000 before grouping.
*/


SELECT dept_name, AVG(salary) AS avg_salary FROM instructor
WHERE salary > 40000
GROUP BY  dept_name;
