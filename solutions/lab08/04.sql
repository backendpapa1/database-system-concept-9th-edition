SELECT r.name, count(*) AS n FROM restaurant r, menu_item m WHERE r.restaurant_id = m.restaurant_id GROUP BY r.name HAVING count(*) > 2 ORDER BY n DESC, r.name;
