SELECT name
FROM passenger
WHERE passenger_id IN (
    SELECT passenger_id FROM booking WHERE status = 'confirmed'
)
ORDER BY name;
