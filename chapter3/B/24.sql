/*
Retrieve course IDs taught in both Fall 2017 and Spring 2018 using INTERSECT.
*/

SELECT course_id FROM section
WHERE semester='Fall' AND year=2017

INTERSECT

SELECT course_id FROM section
WHERE semester='Spring' AND year=2018
;
