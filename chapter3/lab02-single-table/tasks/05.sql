-- Task 05
-- List tracks whose title contains the word "love", regardless of case.
-- (The seed data has "Love Galore", "Love Me JeJe", "Love in the Dark",
--  and "Love Language".)
-- Columns, in this order: title
-- Order by title ascending.
--
-- Write your query below.

SELECT title FROM track
WHERE title ILIKE '%love%'
ORDER BY title ASC;
