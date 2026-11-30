SELECT name, price FROM menu_item WHERE price > (SELECT avg(price) FROM menu_item) ORDER BY price DESC, name;
