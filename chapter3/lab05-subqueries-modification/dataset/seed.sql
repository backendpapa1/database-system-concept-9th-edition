-- Lab 05 seed data.
-- Edge cases: passengers 9 and 10 have no bookings; flights 9-14 have none;
-- bookings 3 and 10 are cancelled (and keep their payments until you delete them).

INSERT INTO airport (code, name, city, country) VALUES
    ('LOS', 'Murtala Muhammed International', 'Lagos',          'Nigeria'),
    ('ABV', 'Nnamdi Azikiwe International',   'Abuja',          'Nigeria'),
    ('KAN', 'Mallam Aminu Kano International','Kano',           'Nigeria'),
    ('PHC', 'Port Harcourt International',    'Port Harcourt',  'Nigeria'),
    ('LHR', 'Heathrow',                       'London',         'UK'),
    ('JFK', 'John F. Kennedy International',  'New York',       'USA'),
    ('ACC', 'Kotoka International',           'Accra',          'Ghana'),
    ('DXB', 'Dubai International',            'Dubai',          'UAE');

INSERT INTO flight (flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price) VALUES
    (1,  'NA101', 'LOS', 'ABV', '2024-06-01 08:00:00', '2024-06-01 09:15:00', 'Boeing 737',      85000.00),
    (2,  'NA102', 'ABV', 'LOS', '2024-06-01 10:00:00', '2024-06-01 11:15:00', 'Boeing 737',      85000.00),
    (3,  'NA201', 'LOS', 'PHC', '2024-06-02 09:30:00', '2024-06-02 10:45:00', 'Airbus A320',     65000.00),
    (4,  'NA301', 'LOS', 'LHR', '2024-06-03 22:00:00', '2024-06-04 05:30:00', 'Boeing 787',     850000.00),
    (5,  'NA302', 'LHR', 'LOS', '2024-06-05 10:00:00', '2024-06-05 17:30:00', 'Boeing 787',     850000.00),
    (6,  'NA401', 'ABV', 'KAN', '2024-06-04 12:00:00', '2024-06-04 13:10:00', 'Boeing 737',      55000.00),
    (7,  'NA501', 'LOS', 'JFK', '2024-06-06 23:00:00', '2024-06-07 06:00:00', 'Airbus A350',    950000.00),
    (8,  'NA601', 'ACC', 'LOS', '2024-06-07 08:30:00', '2024-06-07 09:45:00', 'Boeing 737',      70000.00),
    (9,  'NA701', 'KAN', 'ABV', '2024-06-08 15:00:00', '2024-06-08 16:10:00', 'Boeing 737',      55000.00),
    (10, 'NA801', 'PHC', 'LOS', '2024-06-09 18:00:00', '2024-06-09 19:15:00', 'Airbus A320',     65000.00),
    (11, 'NA901', 'LOS', 'ACC', '2024-06-10 07:00:00', '2024-06-10 08:15:00', 'Boeing 737',      70000.00),
    (12, 'NA111', 'ABV', 'PHC', '2024-06-11 11:00:00', '2024-06-11 12:20:00', 'Bombardier CRJ',  60000.00),
    (13, 'NA951', 'LOS', 'DXB', '2024-06-12 23:30:00', '2024-06-13 08:00:00', 'Airbus A380',   1200000.00),
    (14, 'NA961', 'ABV', 'LHR', '2024-06-13 22:00:00', '2024-06-14 06:00:00', 'Boeing 787',    1500000.00);

INSERT INTO passenger (passenger_id, name, email, phone, country) VALUES
    (1,  'Ada Obi',      'ada@fly.test',     '08011111111',    'Nigeria'),
    (2,  'Tunde Bello',  'tunde@fly.test',   NULL,             'Nigeria'),
    (3,  'Chidi Eze',    'chidi@fly.test',   '08033333333',    'Nigeria'),
    (4,  'Sophie Clark', 'sophie@fly.test',  '+447700900123',  'UK'),
    (5,  'James Smith',  'james@fly.test',   '+12025550123',   'USA'),
    (6,  'Ngozi Okafor', 'ngozi@fly.test',   '08066666666',    'Nigeria'),
    (7,  'Kwame Mensah', 'kwame@fly.test',   '+233244000123',  'Ghana'),
    (8,  'Zara Ahmed',   'zara@fly.test',    NULL,             'Nigeria'),
    (9,  'Liam Brown',   'liam@fly.test',    '+447700900456',  'UK'),
    (10, 'Fatima Yusuf', 'fatima@fly.test',  '08012121212',    'Nigeria');

INSERT INTO booking (booking_id, passenger_id, flight_id, booked_at, seat, fare, status) VALUES
    (1,  1, 1, '2024-05-01 09:00:00', '12A',  85000.00, 'confirmed'),
    (2,  1, 3, '2024-05-02 10:30:00', '4B',   65000.00, 'confirmed'),
    (3,  2, 1, '2024-05-03 11:15:00', NULL,   85000.00, 'cancelled'),
    (4,  3, 4, '2024-05-04 14:00:00', '22C', 900000.00, 'confirmed'),
    (5,  4, 4, '2024-05-05 15:45:00', '18A', 850000.00, 'checked_in'),
    (6,  5, 7, '2024-05-06 16:30:00', '9B',  950000.00, 'confirmed'),
    (7,  6, 2, '2024-05-07 08:20:00', '6C',   85000.00, 'confirmed'),
    (8,  7, 8, '2024-05-08 09:10:00', '3A',   70000.00, 'confirmed'),
    (9,  1, 5, '2024-05-09 10:00:00', '14D', 850000.00, 'confirmed'),
    (10, 6, 6, '2024-05-10 11:30:00', '2B',   55000.00, 'cancelled'),
    (11, 3, 1, '2024-05-11 12:00:00', '15C',  85000.00, 'confirmed'),
    (12, 8, 3, '2024-05-12 13:45:00', '7A',   65000.00, 'confirmed');

INSERT INTO payment (payment_id, booking_id, amount, method, paid_at) VALUES
    (1,  1,  85000.00, 'card',     '2024-05-01 09:05:00'),
    (2,  2,  65000.00, 'transfer', '2024-05-02 10:35:00'),
    (3,  3,  85000.00, 'card',     '2024-05-03 11:20:00'),
    (4,  4, 900000.00, 'card',     '2024-05-04 14:05:00'),
    (5,  5, 850000.00, 'transfer', '2024-05-05 15:50:00'),
    (6,  6, 950000.00, 'card',     '2024-05-06 16:35:00'),
    (7,  7,  85000.00, 'card',     '2024-05-07 08:25:00'),
    (8,  8,  70000.00, 'transfer', '2024-05-08 09:15:00'),
    (9,  9, 850000.00, 'card',     '2024-05-09 10:05:00'),
    (10, 10, 55000.00, 'card',     '2024-05-10 11:35:00'),
    (11, 11, 85000.00, 'card',     '2024-05-11 12:05:00'),
    (12, 12, 65000.00, 'transfer', '2024-05-12 13:50:00');
