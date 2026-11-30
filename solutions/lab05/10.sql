SELECT p.name,
       (SELECT count(*) FROM booking b WHERE b.passenger_id = p.passenger_id) AS n
FROM passenger p
ORDER BY n DESC, p.name ASC;
