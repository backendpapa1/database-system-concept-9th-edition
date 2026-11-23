/*
Retrieve instructor names and salaries, sorted by department ascending and then salary descending.
*/

SELECT name, salary FROM instructor
ORDER BY dept_name ASC, salary DESC;
