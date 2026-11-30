DELETE FROM payment
WHERE booking_id IN (
    SELECT booking_id FROM booking WHERE status = 'cancelled'
);

DELETE FROM booking WHERE status = 'cancelled';
