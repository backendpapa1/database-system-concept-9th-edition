DELETE FROM passenger
WHERE NOT EXISTS (
    SELECT 1 FROM booking b WHERE b.passenger_id = passenger.passenger_id
);
