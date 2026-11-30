-- Task 02 — NOT IN
-- List passengers who have no booking at all.
-- Use NOT IN with a subquery.
-- Columns, in this order: name
-- Order by name ascending.
--
-- Write your query below.

SELECT name FROM passenger
WHERE passenger_id NOT IN (SELECT DISTINCT passenger_id FROM booking)
ORDER BY name ASC;
