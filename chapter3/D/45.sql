/*
Find departments with at least two instructors whose salary is not NULL. Use GROUP BY and HAVING.
*/

SELECT dept_name, count(ID) AS instructor_count FROM instructor
GROUP BY dept_name
HAVING (salary IS NOT NULL) AND instructor_count >= 2;
