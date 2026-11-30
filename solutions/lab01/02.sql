CREATE TABLE menu_item (
    item_id       INT PRIMARY KEY,
    restaurant_id INT NOT NULL REFERENCES restaurant(restaurant_id),
    name          VARCHAR(60) NOT NULL,
    price         NUMERIC(8,2) NOT NULL,
    category      VARCHAR(30) NOT NULL,
    is_available  BOOLEAN
);
