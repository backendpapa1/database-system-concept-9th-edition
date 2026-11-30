-- Task 12
-- List customers who live in Lagos and have a phone, OR who live in Abuja and
-- have no phone. Combine AND/OR with IS NULL / IS NOT NULL.
-- Columns, in this order: name | city
-- Order by name ascending.
--
-- Write your query below.

SELECT name, city FROM customer
WHERE
    (city = 'Lagos' AND  phone IS NOT NULL)
    OR
    (city = 'Abuja' AND phone IS NULL)
ORDER BY name ASC
