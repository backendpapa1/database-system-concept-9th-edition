SELECT city FROM branch
UNION ALL
SELECT city FROM customer
ORDER BY city;
