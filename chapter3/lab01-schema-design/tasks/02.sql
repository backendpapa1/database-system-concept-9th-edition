-- Task 02
-- Create table menu_item:
--   item_id        INT            primary key
--   restaurant_id  INT            not null, foreign key -> restaurant(restaurant_id)
--   name           VARCHAR(60)    not null
--   price          NUMERIC(8,2)   not null
--   category       VARCHAR(30)    not null
--   is_available   BOOLEAN
--
-- Write your CREATE TABLE below.

CREATE TABLE menu_item(
    item_id INT,
    restaurant_id INT NOT NULL REFERENCES restaurant(restaurant_id),
    name VARCHAR(60) NOT NULL,
    price NUMERIC(8,2) NOT NULL CHECK (price > 0),
    category VARCHAR(30)  not null,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (item_id)
);
