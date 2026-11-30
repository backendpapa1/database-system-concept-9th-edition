-- Task 03
-- List albums whose release date is unknown.
-- Columns, in this order: title
-- Order by title ascending.
--
-- Write your query below.

SELECT title FROM album
WHERE release_date IS NULL
ORDER BY title ASC;
