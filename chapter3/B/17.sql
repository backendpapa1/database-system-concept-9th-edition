/*
Retrieve names of instructors who earn more than at least one instructor in Biology. Use two aliases for instructor.
*/

SELECT I.name,I.dept_name,I.salary FROM instructor AS I, instructor AS TI
WHERE TI.dept_name = 'Biology' AND (I.dept_name IS NOT 'Biology') AND I.salary > TI.salary;
