SELECT branch_id, every(status = 'active') AS all_active
FROM loan
GROUP BY branch_id
ORDER BY branch_id;
