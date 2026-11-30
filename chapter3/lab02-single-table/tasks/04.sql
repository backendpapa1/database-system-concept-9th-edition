-- Task 04
-- List users on the premium plan who live in Nigeria.
-- Columns, in this order: username
-- Order by username ascending.
--
-- Write your query below.

SELECT username FROM app_user
WHERE plan = 'premium'
    AND country = 'Nigeria'
ORDER BY username ASC;
