/*
Find course IDs taught in either Fall 2017 or Spring 2018, but not in both. Use set operations.
*/

SELECT course_id from teaches
WHERE semester='Fall' AND year=2017

EXCEPT

SELECT course_id FROM teaches
WHERE semester='Spring' AND year=2018;`
