/*
Retrieve each instructor's name and a calculated salary that is 15% higher. Name the output column proposed_salary;
do not update stored data.
*/

SELECT name,salary, salary * 1.15 AS proposed_salary FROM instructor;
