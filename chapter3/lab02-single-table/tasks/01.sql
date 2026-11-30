-- Task 01
-- List every track's title and duration.
-- Columns, in this order: title | duration_sec
-- Order by duration descending, then title ascending.
--
-- Write your query below.

SELECT title, duration_sec FROM track
ORDER BY duration_sec DESC, title ASC;
