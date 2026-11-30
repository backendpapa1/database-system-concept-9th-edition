INSERT INTO booking (booking_id, passenger_id, flight_id, booked_at, seat, fare, status)
VALUES (
    13,
    11,
    7,
    '2024-05-20 09:00:00',
    '20A',
    (SELECT base_price FROM flight WHERE flight_id = 7),
    'confirmed'
);
