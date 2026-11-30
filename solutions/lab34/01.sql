SELECT flight_id, flight_no, base_price FROM flight WHERE base_price > (SELECT avg(base_price) FROM flight) ORDER BY flight_id;
