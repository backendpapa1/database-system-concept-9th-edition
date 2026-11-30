-- Task 01 — IN
-- List passengers who have at least one confirmed booking.
-- Use IN with a subquery.
-- Columns, in this order: name
-- Order by name ascending.
--
-- Write your query below.

SELECT name FROM passenger
WHERE  passenger.passenger_id IN (SELECT passenger_id FROM booking WHERE status = 'confirmed')
ORDER BY name ASC;
