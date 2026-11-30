SELECT c.name, p.name, r.rating FROM review r, customer c, product p WHERE r.customer_id = c.customer_id AND r.product_id = p.product_id ORDER BY c.name, p.name;
