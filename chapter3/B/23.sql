/*
Retrieve course IDs taught in Fall 2017 OR Spring 2018 using UNION.
*/

SELECT course_id FROM section
WHERE semester='Fall' AND year=2017

UNION

select course_id FROM section
WHERE semester='Spring' AND year=2018
;
