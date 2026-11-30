SELECT status, round(avg(amount), 2) AS avg_amount FROM loan GROUP BY status ORDER BY status;
