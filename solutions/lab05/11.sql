SELECT p.name
FROM passenger p
WHERE NOT EXISTS (
    SELECT 1
    FROM booking b
    WHERE b.passenger_id = p.passenger_id
      AND b.status = 'cancelled'
)
ORDER BY p.name;
