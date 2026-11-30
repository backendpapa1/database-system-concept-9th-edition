SELECT flight_id, flight_no, base_price
FROM flight
WHERE base_price > ANY (
    SELECT base_price FROM flight WHERE origin = 'LOS'
)
ORDER BY flight_id;
