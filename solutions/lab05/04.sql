SELECT f.flight_id, f.flight_no
FROM flight f
WHERE NOT EXISTS (
    SELECT 1 FROM booking b WHERE b.flight_id = f.flight_id
)
ORDER BY f.flight_id;
