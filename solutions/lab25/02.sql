SELECT t.txn_id, b.name, a.account_type, t.amount FROM txn t, account a, branch b WHERE t.account_id = a.account_id AND a.branch_id = b.branch_id ORDER BY t.txn_id;
