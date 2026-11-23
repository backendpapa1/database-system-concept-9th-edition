/*
Find names of instructors who teach at least one section in 2018. Each instructor should appear once.
*/

SELECT   DISTINCT name FROM teaches, instructor
WHERE teaches.ID=instructor.ID;
