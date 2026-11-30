SELECT name, price FROM product WHERE price > (SELECT avg(price) FROM product) ORDER BY price DESC, name;
