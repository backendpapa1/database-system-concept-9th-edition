CREATE TABLE restaurant (
    restaurant_id INT PRIMARY KEY,
    name          VARCHAR(60) NOT NULL,
    city          VARCHAR(40) NOT NULL,
    rating        NUMERIC(2,1),
    opened_on     DATE
);
