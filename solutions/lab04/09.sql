SELECT branch_id, sum(amount) AS total
FROM loan
GROUP BY branch_id
HAVING sum(amount) > 500000
ORDER BY total DESC, branch_id ASC;
