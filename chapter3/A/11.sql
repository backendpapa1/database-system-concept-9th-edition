/*
Retrieve names of instructors in Comp. Sci. OR Biology.
*/

SELECT name FROM instructor
WHERE dept_name='Comp. Sci.' OR dept_name='Biology';
