SELECT p.name, count(*) AS n FROM passenger p, booking b WHERE p.passenger_id = b.passenger_id GROUP BY p.name HAVING count(*) > 1 ORDER BY n DESC, p.name;
