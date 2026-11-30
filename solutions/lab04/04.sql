SELECT city FROM branch
UNION
SELECT city FROM customer
ORDER BY city;
