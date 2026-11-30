SELECT kind, sum(amount) AS total FROM txn GROUP BY kind ORDER BY kind;
