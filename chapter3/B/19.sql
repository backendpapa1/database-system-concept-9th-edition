/*
Retrieve department names where the building name contains 'Watson'
*/

SELECT dept_name FROM department
WHERE building LIKE '%Watson%';
