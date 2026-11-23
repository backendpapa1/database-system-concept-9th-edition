/*
Retrieve instructor names and the course IDs they teach. Match instructor and teaches using ID.
*/

SELECT name, course_id FROM teaches, instructor
WHERE teaches.id = instructor.id;
