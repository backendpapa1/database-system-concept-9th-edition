-- Task 05 — ANY
-- List flights whose base_price is greater than the base_price of at least one
-- flight departing from LOS.
-- Use > ANY with a subquery.
-- Columns, in this order: flight_id | flight_no | base_price
-- Order by flight_id ascending.
--
-- Write your query below.

SELECT flight_id, flight_no, base_price FROM flight
WHERE base_price > ANY (
    SELECT base_price FROM flight
    WHERE flight.destination = 'LOS'
)
ORDER BY flight_id ASC;
