SELECT restaurant_id, count(*) AS n FROM menu_item GROUP BY restaurant_id ORDER BY restaurant_id;
