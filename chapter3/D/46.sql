/*
Retrieve names of instructors who are not in Finance and whose salary is not NULL.
*/

SELECT DISTINCT name FROM instructor
WHERE (dept_name IS NOT 'Finance') AND (salary IS NOT NULL);
