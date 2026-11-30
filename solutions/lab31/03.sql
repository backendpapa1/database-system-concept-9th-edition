SELECT pay.payment_id, p.name, pay.amount FROM payment pay, booking b, passenger p WHERE pay.booking_id = b.booking_id AND b.passenger_id = p.passenger_id ORDER BY pay.payment_id;
