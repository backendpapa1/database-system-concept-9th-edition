SELECT city, count(*) AS total, count(phone) AS with_phone
FROM customer
GROUP BY city
ORDER BY city;
