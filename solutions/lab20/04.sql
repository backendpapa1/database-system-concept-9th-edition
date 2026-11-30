SELECT p.name, round(avg(r.rating), 2) AS avg_rating FROM product p, review r WHERE p.product_id = r.product_id GROUP BY p.name ORDER BY p.name;
