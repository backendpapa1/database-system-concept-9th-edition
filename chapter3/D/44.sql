/*
Find the number of different course sections taught by each instructor. Display instructor ID and count.
*/

SELECT DISTINCT ID, count(DISTINCT section.sec_id) FROM teaches, section
WHERE teaches.sec_id = section.sec_id
GROUP BY ID;
