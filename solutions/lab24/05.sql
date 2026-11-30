SELECT txn_id, amount FROM txn WHERE kind = 'credit' AND amount >= 100000 ORDER BY amount DESC, txn_id;
