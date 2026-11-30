SELECT f.flight_id, f.flight_no FROM flight f WHERE NOT EXISTS (SELECT 1 FROM booking b, payment pay WHERE b.flight_id = f.flight_id AND b.booking_id = pay.booking_id) ORDER BY f.flight_id;
