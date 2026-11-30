-- Task 13 — the NULL trap
-- Write this query exactly as asked: albums whose release_date equals NULL.
--
--     SELECT title FROM album WHERE release_date = NULL ...
--
-- It will return zero rows. That is the correct result, not a bug.
-- After you run it, explain in your own words why. Then compare it with task 03.
--
-- Columns, in this order: title
-- Order by title ascending.
--
-- Write your query below.

SELECT title FROM album
WHERE release_date = NULL
ORDER by title ASC;


-- NULL = NULL is unknown
