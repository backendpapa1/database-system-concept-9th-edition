-- Lab 05 final-state checks. Runs in a transaction and rolls back.
BEGIN;

CREATE FUNCTION pg_temp.try_sql(stmt text) RETURNS text
LANGUAGE plpgsql AS $$
BEGIN
    EXECUTE stmt;
    RETURN 'accepted';
EXCEPTION WHEN others THEN
    RETURN SQLSTATE;
END;
$$;

SELECT test, result
FROM (
    SELECT 'booking_count' AS test,
           CASE WHEN (SELECT count(*) FROM booking) = 11 THEN 'PASS' ELSE 'FAIL' END AS result
    UNION ALL
    SELECT 'cancelled_payments_gone',
           CASE WHEN NOT EXISTS (SELECT 1 FROM payment WHERE booking_id IN (3, 10)) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'checked_in_count',
           CASE WHEN (SELECT count(*) FROM booking WHERE status = 'checked_in') = 7 THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'fk_blocks_passenger_delete',
           CASE WHEN pg_temp.try_sql('DELETE FROM passenger WHERE passenger_id = 1') = '23503'
                THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'los_price_1',
           CASE WHEN (SELECT base_price FROM flight WHERE flight_id = 1) = 93500.00 THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'los_price_7',
           CASE WHEN (SELECT base_price FROM flight WHERE flight_id = 7) = 1045000.00 THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'los_price_13',
           CASE WHEN (SELECT base_price FROM flight WHERE flight_id = 13) = 1320000.00 THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'new_booking',
           CASE WHEN EXISTS (
                    SELECT 1 FROM booking
                    WHERE booking_id = 13
                      AND passenger_id = 11
                      AND flight_id = 7
                      AND seat = '20A'
                      AND fare = 950000.00
                      AND status = 'confirmed'
                ) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'new_passenger',
           CASE WHEN EXISTS (
                    SELECT 1 FROM passenger
                    WHERE passenger_id = 11
                      AND name = 'Bola Adeyemi'
                      AND phone IS NULL
                ) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'no_cancelled_bookings',
           CASE WHEN NOT EXISTS (SELECT 1 FROM booking WHERE status = 'cancelled') THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'no_booking_passengers_gone',
           CASE WHEN NOT EXISTS (SELECT 1 FROM passenger WHERE passenger_id IN (9, 10)) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'non_los_price_2',
           CASE WHEN (SELECT base_price FROM flight WHERE flight_id = 2) = 85000.00 THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'payment_count',
           CASE WHEN (SELECT count(*) FROM payment) = 10 THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'tunde_remains',
           CASE WHEN EXISTS (SELECT 1 FROM passenger WHERE passenger_id = 2) THEN 'PASS' ELSE 'FAIL' END
) checks
ORDER BY test;

ROLLBACK;
