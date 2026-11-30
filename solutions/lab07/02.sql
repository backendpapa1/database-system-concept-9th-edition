SELECT m.name, r.name, r.city FROM menu_item m, restaurant r WHERE m.restaurant_id = r.restaurant_id ORDER BY r.name, m.name;
