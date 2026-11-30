-- Task 09 — debug the Cartesian product
-- The query below is SUPPOSED to list the product and customer for order 1002.
-- It returns 80 rows instead of 1, because a join condition is missing.
--
--     SELECT p.name, c.name
--     FROM customer c, product p, order_item oi
--     WHERE oi.order_id = 1002;
--
-- Fix it. Keep the same columns and order.
-- Columns, in this order: product name | customer name
-- Order by product name ascending.
--
-- Write your corrected query below.

    SELECT p.name, c.name
    FROM customer c, product p, order_item oi, orders o
    WHERE oi.order_id = 1002
        AND oi.product_id = p.product_id
        AND oi.order_id = o.order_id
        AND o.customer_id = c.customer_id;
