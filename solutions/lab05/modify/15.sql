UPDATE booking
SET status = 'checked_in'
WHERE status = 'confirmed'
  AND flight_id IN (
      SELECT flight_id
      FROM flight
      WHERE departs_at < '2024-06-05 00:00:00'
  );
