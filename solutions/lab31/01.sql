SELECT f.flight_id, f.flight_no, o.city, d.city FROM flight f, airport o, airport d WHERE f.origin = o.code AND f.destination = d.code ORDER BY f.flight_id;
