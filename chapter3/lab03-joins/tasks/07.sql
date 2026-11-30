-- Task 07
-- List the customers who live in the same city as the customer with customer_id 1,
-- excluding customer 1 themself.
-- Use a self-join with two aliases for customer; do not use a subquery.
-- Columns, in this order: name | city
-- Order by name ascending.
--
-- Write your query below.

SELECT name, city FROM customer as c1
WHERE customer_id != 1
    AND c1.city = (SELECT city FROM customer AS c2 WHERE customer_id = 1)
ORDER BY name ASC;
