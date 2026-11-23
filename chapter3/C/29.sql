/*
Count the non-NULL salary values in instructor.
*/


SELECT count(*) FROM instructor
WHERE salary IS NOT NULL;
