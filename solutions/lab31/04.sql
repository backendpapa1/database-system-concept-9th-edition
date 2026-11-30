SELECT DISTINCT p.name FROM passenger p, booking b, flight f WHERE p.passenger_id = b.passenger_id AND b.flight_id = f.flight_id AND f.destination = 'LHR' ORDER BY p.name;
