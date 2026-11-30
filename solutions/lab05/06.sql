SELECT flight_id, flight_no, base_price
FROM flight
WHERE base_price > ALL (
    SELECT base_price FROM flight WHERE origin = 'LOS'
)
ORDER BY flight_id;
