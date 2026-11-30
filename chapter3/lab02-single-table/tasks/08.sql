-- Task 08
-- List explicit tracks that last longer than 3 minutes (180 seconds).
-- Columns, in this order: title | duration_sec
-- Order by duration descending, then title ascending.
--
-- Write your query below.

SELECT title,duration_sec FROM track
WHERE duration_sec > 180
    AND explicit IS TRUE
ORDER BY duration_sec DESC, title ASC;
