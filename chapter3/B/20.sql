/*
Retrieve names of instructors whose names do not contain 'ar'
*/


SELECT name FROM instructor
WHERE name NOT LIKE '%ar%';
