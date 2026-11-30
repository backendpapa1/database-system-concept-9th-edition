SELECT method, sum(amount) AS total FROM payment GROUP BY method ORDER BY method;
