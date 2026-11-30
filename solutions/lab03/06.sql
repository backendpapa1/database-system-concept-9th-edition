SELECT a.city, a.name, b.name
FROM customer a, customer b
WHERE a.city = b.city
  AND a.customer_id < b.customer_id
ORDER BY a.city, a.name, b.name;
