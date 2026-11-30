-- Task 06
-- Find every pair of different customers who live in the same city.
-- Return each pair only once (hint: require the first customer_id < the second).
-- Columns, in this order: city | customer1 | customer2
-- Order by city ascending, then customer1 ascending, then customer2 ascending.
--
-- Write your query below.

SELECT c1.city , c1.name as customer1, c2.name as customer2 FROM customer AS c1, customer AS c2
WHERE c1.city = c2.city
    AND c1.customer_id < c2.customer_id
ORDER BY c1.city ASC, customer1 ASC, customer2 ASC;
