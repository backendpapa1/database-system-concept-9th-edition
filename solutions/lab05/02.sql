SELECT name
FROM passenger
WHERE passenger_id NOT IN (SELECT passenger_id FROM booking)
ORDER BY name;
