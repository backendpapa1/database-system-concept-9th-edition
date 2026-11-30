SELECT b.booking_id, p.name, f.flight_no, b.status FROM booking b, passenger p, flight f WHERE b.passenger_id = p.passenger_id AND b.flight_id = f.flight_id ORDER BY b.booking_id;
