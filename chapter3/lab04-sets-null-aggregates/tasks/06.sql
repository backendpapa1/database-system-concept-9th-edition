-- Task 06
-- List customers whose phone number is unknown.
-- Columns, in this order: name | city
-- Order by name ascending.
--
-- Write your query below.

SELECT name, city FROM customer
WHERE phone IS NULL
ORDER BY name ASC;
