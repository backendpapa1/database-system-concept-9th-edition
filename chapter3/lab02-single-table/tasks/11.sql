-- Task 11
-- For every premium user, build a label of the form  username (country)
-- using string concatenation.
-- Columns, in this order: label
-- Order by label ascending.
--
-- Write your query below.

SELECT (username || ' (' || country || ')') AS label FROM app_user
WHERE plan = 'premium'
ORDER BY label ASC;
