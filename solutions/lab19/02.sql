SELECT p.name, r.review_id FROM product p, review r WHERE p.product_id = r.product_id ORDER BY p.name, r.review_id;
