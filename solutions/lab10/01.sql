SELECT name FROM restaurant WHERE restaurant_id IN (SELECT restaurant_id FROM menu_item WHERE price > 6000) ORDER BY name;
