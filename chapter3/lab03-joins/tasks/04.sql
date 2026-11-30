-- Task 04
-- List delivered orders, with the customer name first.
-- Use table aliases (for example c and o) in your query.
-- Columns, in this order: name | order_id
-- Order by order_id ascending.
--
-- Write your query below.

SELECT name, order_id FROM customer, orders
WHERE status = 'delivered'
    AND orders.customer_id = customer.customer_id
ORDER BY order_id ASC;
