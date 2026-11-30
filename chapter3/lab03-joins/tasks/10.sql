-- Task 10
-- List every order line with the customer name, product name, quantity,
-- and order date. This needs four tables.
-- Columns, in this order: name (customer) | name (product) | quantity | order_date
-- Order by order_date ascending, then customer name, then product name.
--
-- Write your query below.

SELECT c.name, p.name, quantity, order_date FROM customer c, orders o, order_item oi, product p
WHERE oi.product_id = p.product_id
    AND oi.order_id = o.order_id
    AND o.customer_id = c.customer_id
ORDER BY order_date ASC, c.name ASC, p.name ASC;
