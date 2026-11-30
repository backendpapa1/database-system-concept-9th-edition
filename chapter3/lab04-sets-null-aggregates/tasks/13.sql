-- Task 13
-- For each city, show the total number of customers and the number with a
-- known phone.
-- Columns, in this order: city | total | with_phone
-- Order by city ascending.
--
-- Write your query below.


SELECT city, COUNT(customer_id) as total,  COUNT(phone) FROM customer
GROUP BY city
ORDER BY city ASC;
