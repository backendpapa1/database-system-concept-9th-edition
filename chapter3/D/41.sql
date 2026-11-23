/*
Retrieve each department name and its maximum instructor salary. Sort by maximum salary, highest first.
*/

SELECT dept_name, MAX(salary) AS instructor_salary FROM instructor
GROUP BY dept_name
ORDER BY instructor_salary DESC
