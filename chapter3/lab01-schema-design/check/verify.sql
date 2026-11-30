-- Lab 01 final-state checks. Runs in a transaction and rolls back.
-- Scope: 3.2.2 only -- primary key, foreign key, not null, drop table,
-- alter table add/drop. CHECK, UNIQUE, DEFAULT and ON DELETE CASCADE are
-- deliberately not required here; the book introduces them in 4.4.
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

-- 1. Tables exist.
SELECT 'table_' || t AS test,
       CASE WHEN EXISTS (
                SELECT 1 FROM information_schema.tables
                WHERE table_schema = current_schema() AND table_name = t
            ) THEN 'PASS' ELSE 'FAIL' END AS result
FROM (VALUES
        ('restaurant'), ('menu_item'), ('customer'), ('orders'),
        ('order_item'), ('courier'), ('delivery')
     ) AS v(t)
ORDER BY test;

-- 2. Columns, primary key, and foreign keys.
SELECT test, result
FROM (
    SELECT 'column_customer_loyalty_points' AS test,
           CASE WHEN EXISTS (
                    SELECT 1 FROM information_schema.columns
                    WHERE table_schema = current_schema()
                      AND table_name = 'customer'
                      AND column_name = 'loyalty_points'
                ) THEN 'PASS' ELSE 'FAIL' END AS result
    UNION ALL
    SELECT 'column_customer_nickname_absent',
           CASE WHEN NOT EXISTS (
                    SELECT 1 FROM information_schema.columns
                    WHERE table_schema = current_schema()
                      AND table_name = 'customer'
                      AND column_name = 'nickname'
                ) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'fk_delivery_courier',
           CASE WHEN EXISTS (
                    SELECT 1 FROM information_schema.table_constraints tc
                    JOIN information_schema.constraint_column_usage ccu
                      ON tc.constraint_name = ccu.constraint_name
                     AND tc.table_schema = ccu.table_schema
                    WHERE tc.table_schema = current_schema()
                      AND tc.table_name = 'delivery'
                      AND tc.constraint_type = 'FOREIGN KEY'
                      AND ccu.table_name = 'courier'
                ) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'fk_menu_item_restaurant',
           CASE WHEN EXISTS (
                    SELECT 1 FROM information_schema.table_constraints tc
                    JOIN information_schema.constraint_column_usage ccu
                      ON tc.constraint_name = ccu.constraint_name
                     AND tc.table_schema = ccu.table_schema
                    WHERE tc.table_schema = current_schema()
                      AND tc.table_name = 'menu_item'
                      AND tc.constraint_type = 'FOREIGN KEY'
                      AND ccu.table_name = 'restaurant'
                ) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'fk_order_item_orders',
           CASE WHEN EXISTS (
                    SELECT 1 FROM information_schema.table_constraints tc
                    JOIN information_schema.constraint_column_usage ccu
                      ON tc.constraint_name = ccu.constraint_name
                     AND tc.table_schema = ccu.table_schema
                    WHERE tc.table_schema = current_schema()
                      AND tc.table_name = 'order_item'
                      AND tc.constraint_type = 'FOREIGN KEY'
                      AND ccu.table_name = 'orders'
                ) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'fk_orders_customer',
           CASE WHEN EXISTS (
                    SELECT 1 FROM information_schema.table_constraints tc
                    JOIN information_schema.constraint_column_usage ccu
                      ON tc.constraint_name = ccu.constraint_name
                     AND tc.table_schema = ccu.table_schema
                    WHERE tc.table_schema = current_schema()
                      AND tc.table_name = 'orders'
                      AND tc.constraint_type = 'FOREIGN KEY'
                      AND ccu.table_name = 'customer'
                ) THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'pk_order_item',
           CASE WHEN (
                    SELECT string_agg(kcu.column_name, ',' ORDER BY kcu.ordinal_position)
                    FROM information_schema.table_constraints tc
                    JOIN information_schema.key_column_usage kcu
                      ON tc.constraint_name = kcu.constraint_name
                     AND tc.table_schema = kcu.table_schema
                     AND tc.table_name = kcu.table_name
                    WHERE tc.table_schema = current_schema()
                      AND tc.table_name = 'order_item'
                      AND tc.constraint_type = 'PRIMARY KEY'
                ) = 'order_id,item_id' THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'scratch_table_absent',
           CASE WHEN NOT EXISTS (
                    SELECT 1 FROM information_schema.tables
                    WHERE table_schema = current_schema() AND table_name = 'scratch'
                ) THEN 'PASS' ELSE 'FAIL' END
) checks
ORDER BY test;

-- 3. Foreign keys and not null actually reject bad data.
SELECT test, result
FROM (
    SELECT 'enforce_fk_delivery_courier' AS test,
           CASE WHEN pg_temp.try_sql($q$INSERT INTO delivery
                    (delivery_id, order_id, courier_id)
                    VALUES (99, 1001, 999)$q$) = '23503'
                THEN 'PASS' ELSE 'FAIL' END AS result
    UNION ALL
    SELECT 'enforce_fk_menu_item_restaurant',
           CASE WHEN pg_temp.try_sql($q$INSERT INTO menu_item
                    (item_id, restaurant_id, name, price, category)
                    VALUES (998, 999, 'Bad', 100, 'Test')$q$) = '23503'
                THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'enforce_not_null_customer_name',
           CASE WHEN pg_temp.try_sql($q$INSERT INTO customer
                    (customer_id, name, email, phone, city, signup_date)
                    VALUES (98, NULL, 'x@example.com', NULL, 'Lagos', current_date)$q$) = '23502'
                THEN 'PASS' ELSE 'FAIL' END
    UNION ALL
    SELECT 'enforce_parent_delete_blocked',
           CASE WHEN pg_temp.try_sql($q$DELETE FROM restaurant WHERE restaurant_id = 1$q$) = '23503'
                THEN 'PASS' ELSE 'FAIL' END
) checks
ORDER BY test;

ROLLBACK;
