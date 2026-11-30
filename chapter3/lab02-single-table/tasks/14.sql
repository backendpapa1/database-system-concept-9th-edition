-- Task 14
-- List the usernames of premium users, but order them by signup_date ascending.
-- signup_date is NOT one of the selected columns. That is allowed.
-- Columns, in this order: username
--
-- Write your query below.

SELECT username FROM app_user
WHERE plan = 'premium'
ORDER BY signup_date ASC;
