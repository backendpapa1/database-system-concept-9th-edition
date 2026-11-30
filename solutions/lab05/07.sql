SELECT f.flight_id, f.flight_no, f.origin, f.base_price
FROM flight f
WHERE f.base_price > (
    SELECT avg(f2.base_price)
    FROM flight f2
    WHERE f2.origin = f.origin
)
ORDER BY f.flight_id;
