/*
Retrieve course IDs taught in Fall 2017 but not Spring 2018 using EXCEPT.
*/


SELECT course_id FROM section
WHERE semester='Fall' AND year=2017

EXCEPT

SELECT course_id FROM section
WHERE semester='Spring' AND year=2018
;
