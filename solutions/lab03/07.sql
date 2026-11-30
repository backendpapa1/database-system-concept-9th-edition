SELECT c.name, c.city
FROM customer c, customer a
WHERE a.customer_id = 1
  AND c.city = a.city
  AND c.customer_id <> a.customer_id
ORDER BY c.name;
