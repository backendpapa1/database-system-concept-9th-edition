-- Task 04 — NOT EXISTS
-- List flights that have no bookings.
-- Use NOT EXISTS with a correlated subquery.
-- Columns, in this order: flight_id | flight_no
-- Order by flight_id ascending.
--
-- Write your query below.

SELECT flight_id, flight_no FROM flight
WHERE NOT EXISTS (
    SELECT 1 FROM booking
    WHERE flight.flight_id = booking.flight_id
)
ORDER BY flight_id ASC;
