SELECT f.flight_id, f.flight_no, p.name, b.seat FROM flight f, booking b, passenger p WHERE f.flight_id = b.flight_id AND b.passenger_id = p.passenger_id ORDER BY f.flight_id, p.name;
