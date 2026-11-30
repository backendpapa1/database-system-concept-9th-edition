SELECT name FROM passenger WHERE passenger_id IN (SELECT b.passenger_id FROM booking b, flight f WHERE b.flight_id = f.flight_id AND f.destination = 'LHR') ORDER BY name;
