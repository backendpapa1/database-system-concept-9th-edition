-- Lab 03 seed data.
-- Note: customers 1 and 6 share the name "Ada Obi" but live in different cities.

INSERT INTO customer (customer_id, name, city, email, joined_on) VALUES
    (1, 'Ada Obi',      'Lagos', 'ada@shop.test',    '2023-01-10'),
    (2, 'Tunde Bello',  'Lagos', 'tunde@shop.test',  '2023-02-15'),
    (3, 'Chidi Eze',    'Abuja', 'chidi@shop.test',  '2023-03-20'),
    (4, 'Funmi Ade',    'Lagos', 'funmi@shop.test',  '2023-04-05'),
    (5, 'Musa Ibrahim', 'Abuja', 'musa@shop.test',   '2023-05-12'),
    (6, 'Ada Obi',      'Abuja', 'ada2@shop.test',   '2023-06-01'),
    (7, 'Ngozi Okafor', 'Kano',  'ngozi@shop.test',  '2023-07-19'),
    (8, 'David Mark',   'Lagos', 'david@shop.test',  '2023-08-23');

INSERT INTO product (product_id, name, category, price, stock) VALUES
    (1,  'Jollof Rice Mix',          'Food',        2500.00, 100),
    (2,  'Suya Spice',               'Food',        1800.00,  60),
    (3,  'Wireless Earbuds',         'Electronics',45000.00,  25),
    (4,  'Phone Case',               'Electronics', 3500.00, 200),
    (5,  'Running Shoes',            'Fashion',    32000.00,  40),
    (6,  'Ankara Dress',             'Fashion',    18000.00,  15),
    (7,  'Blender',                  'Home',       27000.00,  10),
    (8,  'Coffee Mug',               'Home',        2500.00, 300),
    (9,  'Novel: The Famished Road', 'Books',       6500.00,  50),
    (10, 'Novel: Things Fall Apart', 'Books',       5000.00,  80);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
    (1001, 1, '2024-01-05', 'delivered'),
    (1002, 2, '2024-01-06', 'delivered'),
    (1003, 3, '2024-01-10', 'shipped'),
    (1004, 4, '2024-01-12', 'pending'),
    (1005, 5, '2024-01-15', 'cancelled'),
    (1006, 1, '2024-02-01', 'delivered'),
    (1007, 6, '2024-02-03', 'delivered'),
    (1008, 7, '2024-02-10', 'shipped'),
    (1009, 2, '2024-02-14', 'delivered'),
    (1010, 3, '2024-02-20', 'pending');

INSERT INTO order_item (order_id, product_id, quantity, unit_price) VALUES
    (1001,  1, 2,  2500.00),
    (1001,  8, 1,  2500.00),
    (1002,  3, 1, 45000.00),
    (1003,  5, 1, 32000.00),
    (1003,  4, 1,  3500.00),
    (1004,  6, 2, 18000.00),
    (1005,  7, 1, 27000.00),
    (1006,  2, 3,  1800.00),
    (1006,  9, 1,  6500.00),
    (1007,  1, 1,  2500.00),
    (1007, 10, 2,  5000.00),
    (1008,  3, 2, 45000.00),
    (1009,  8, 4,  2500.00),
    (1009,  4, 2,  3500.00),
    (1010,  5, 1, 32000.00),
    (1010,  6, 1, 18000.00);

INSERT INTO review (review_id, customer_id, product_id, rating, comment, reviewed_on) VALUES
    (1, 1, 1, 5, 'Great taste',              '2024-01-20'),
    (2, 2, 3, 4, 'Good sound',               '2024-01-25'),
    (3, 3, 5, 5, 'Very comfortable',         '2024-02-02'),
    (4, 1, 8, 4, 'Nice mug',                 '2024-02-05'),
    (5, 7, 3, 3, 'Battery could be better',  '2024-02-12'),
    (6, 4, 6, 5, 'Beautiful dress',          '2024-02-15'),
    (7, 8, 9, 5, 'Classic',                  '2024-02-18'),
    (8, 6, 1, 4, 'Tasty',                    '2024-02-20');

-- Drill additions: a product nobody ordered, and a review with no comment.
INSERT INTO product (product_id, name, category, price, stock) VALUES
    (11, 'Desk Lamp', 'Home', 12000.00, 5);
INSERT INTO review (review_id, customer_id, product_id, rating, comment, reviewed_on) VALUES
    (9, 5, 2, 4, NULL, '2024-02-25');
