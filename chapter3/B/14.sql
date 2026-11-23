/*
Retrieve each instructor's name, department name, and department building. Match instructor and department using dept_name.
*/

SELECT name, instructor.dept_name, building FROM instructor,department;
