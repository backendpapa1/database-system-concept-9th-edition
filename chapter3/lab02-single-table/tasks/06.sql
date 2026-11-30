-- Task 06
-- Show each track's title and its duration in minutes.
-- Round the minutes to one decimal place.
-- Columns, in this order: title | minutes
-- Order by minutes descending, then title ascending.
--
-- Write your query below.

SELECT title, ROUND(duration_sec / 60.0, 1) AS minutes FROM track
ORDER BY minutes DESC, title ASC;
