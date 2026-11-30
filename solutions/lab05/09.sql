WITH revenue AS (
    SELECT b.flight_id, sum(p.amount) AS total
    FROM booking b, payment p
    WHERE b.booking_id = p.booking_id
    GROUP BY b.flight_id
)
SELECT f.flight_id, f.flight_no, r.total AS revenue
FROM flight f, revenue r
WHERE f.flight_id = r.flight_id
  AND r.total > 100000
ORDER BY revenue DESC, f.flight_id ASC;
