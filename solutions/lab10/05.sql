SELECT m.category, m.name, m.price FROM menu_item m WHERE m.price = (SELECT max(m2.price) FROM menu_item m2 WHERE m2.category = m.category) ORDER BY m.category;
