-- Task 12
-- List tracks whose duration is between 150 and 240 seconds, inclusive.
-- Columns, in this order: title | duration_sec
-- Order by duration ascending, then title ascending.
--
-- Write your query below.

SELECT title, duration_sec FROM track
WHERE duration_sec BETWEEN 150 AND 240
ORDER BY duration_sec ASC, title ASC;
