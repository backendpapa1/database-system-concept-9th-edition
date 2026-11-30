-- Food-delivery drill data. Adds a few rows beyond lab 01 so the drills have
-- customers with no orders, cities without restaurants, and unsold items.

INSERT INTO restaurant (restaurant_id, name, city, rating, opened_on) VALUES
    (1, 'Spice Route', 'Lagos', 4.5, '2020-01-15'),
    (2, 'Burger Barn', 'Lagos', 4.1, '2019-06-01'),
    (3, 'Sushi Zen',   'Abuja', 4.8, '2021-03-10'),
    (4, 'Mama Put',    'Lagos', 3.9, '2018-11-20'),
    (5, 'Green Bowl',  'Abuja', 4.3, '2022-05-05');

INSERT INTO menu_item (item_id, restaurant_id, name, price, category, is_available) VALUES
    (101, 1, 'Jollof Rice',    3500.00, 'Main',   TRUE),
    (102, 1, 'Suya Platter',   5000.00, 'Grill',  TRUE),
    (103, 1, 'Puff Puff',      1500.00, 'Snack',  TRUE),
    (201, 2, 'Classic Burger', 4500.00, 'Main',   TRUE),
    (202, 2, 'Fries',          2000.00, 'Side',   TRUE),
    (203, 2, 'Milkshake',      3000.00, 'Drink',  FALSE),
    (301, 3, 'Salmon Nigiri',  8000.00, 'Main',   TRUE),
    (302, 3, 'Miso Soup',      2500.00, 'Starter',TRUE),
    (401, 4, 'Egusi Soup',     3000.00, 'Main',   TRUE),
    (402, 4, 'Eba',            1000.00, 'Side',   TRUE),
    (501, 5, 'Chicken Salad',  4000.00, 'Main',   TRUE),
    (502, 5, 'Smoothie',       3500.00, 'Drink',  TRUE),
    (601, 5, 'Vegan Bowl',     4500.00, 'Main',   TRUE),
    (602, 3, 'Tempura',        7000.00, 'Main',   TRUE);

INSERT INTO customer (customer_id, name, email, phone, city, signup_date) VALUES
    (1, 'Ada Obi',      'ada@example.com',    '08011111111', 'Lagos', '2023-01-10'),
    (2, 'Tunde Bello',  'tunde@example.com',  NULL,          'Lagos', '2023-02-15'),
    (3, 'Chidi Eze',    'chidi@example.com',  '08033333333', 'Abuja', '2023-03-20'),
    (4, 'Funmi Ade',    'funmi@example.com',  '08044444444', 'Lagos', '2023-04-05'),
    (5, 'Musa Ibrahim', 'musa@example.com',   '08055555555', 'Abuja', '2023-05-12'),
    (6, 'Ngozi Okafor', 'ngozi@example.com',  '08066666666', 'Abuja', '2023-06-10'),
    (7, 'David Mark',   'david@example.com',  NULL,          'Lagos', '2023-07-15'),
    (8, 'Bola Adeyemi', 'bola@example.com',   '08088888888', 'Kano',  '2023-08-01');

INSERT INTO orders (order_id, customer_id, restaurant_id, order_time, status, total_amount) VALUES
    (1001, 1, 1, '2024-01-05 12:30:00', 'pending',    8500.00),
    (1002, 2, 2, '2024-01-05 13:15:00', 'delivered',  6500.00),
    (1003, 1, 3, '2024-01-06 19:00:00', 'delivered', 10500.00),
    (1004, 3, 1, '2024-01-07 20:15:00', 'cancelled',  3500.00),
    (1005, 4, 5, '2024-01-08 11:45:00', 'preparing',  7500.00),
    (1006, 5, 2, '2024-01-08 18:30:00', 'delivering', 4500.00);

INSERT INTO order_item (order_id, item_id, quantity, unit_price) VALUES
    (1001, 101, 1, 3500.00),
    (1001, 102, 1, 5000.00),
    (1002, 201, 1, 4500.00),
    (1002, 202, 1, 2000.00),
    (1003, 301, 1, 8000.00),
    (1003, 302, 1, 2500.00),
    (1004, 101, 1, 3500.00),
    (1005, 501, 1, 4000.00),
    (1005, 502, 1, 3500.00),
    (1006, 201, 1, 4500.00);

INSERT INTO courier (courier_id, name, phone, vehicle_type, hired_on) VALUES
    (1, 'Segun Ade',    '08066666666', 'bike',    '2022-01-01'),
    (2, 'Ngozi Okafor', '08077777777', 'scooter', '2022-06-15'),
    (3, 'Ime Ekanem',   '08088888888', 'car',     '2023-02-01');

INSERT INTO delivery (delivery_id, order_id, courier_id, picked_up_at, delivered_at) VALUES
    (1, 1002, 1, '2024-01-05 13:30:00', '2024-01-05 14:10:00'),
    (2, 1003, 2, '2024-01-06 19:20:00', '2024-01-06 20:05:00'),
    (3, 1006, 3, NULL, NULL);
