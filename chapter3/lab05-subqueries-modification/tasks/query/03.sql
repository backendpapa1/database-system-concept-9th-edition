-- Task 03 — EXISTS
-- List flights that have at least one booking.
-- Use EXISTS with a correlated subquery.
-- Columns, in this order: flight_id | flight_no
-- Order by flight_id ascending.
--
-- Write your query below.

SELECT flight_id, flight_no FROM flight
WHERE EXISTS (
    SELECT 1 FROM booking
    WHERE booking.flight_id = flight.flight_id
)
ORDER BY flight_id ASC;
