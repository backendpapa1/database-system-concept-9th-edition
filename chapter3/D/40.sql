/*
Retrieve instructor names and department buildings, including only instructors whose salary is greater than 70000.
*/

SELECT name, building FROM instructor, department
WHERE salary > 70000;
