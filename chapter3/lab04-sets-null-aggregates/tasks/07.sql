-- Task 07
-- In ONE row, show:
--   total_customers  = number of customer rows
--   with_phone       = number of customers with a known phone
--   distinct_cities  = number of different customer cities
-- Columns, in this order: total_customers | with_phone | distinct_cities
--
-- Write your query below.


SELECT count(customer_id) as total_customers, count(phone) as with_phone, count(DISTINCT city) as distinct_cities FROM customer;
