SELECT account_id, balance FROM account WHERE balance > (SELECT avg(balance) FROM account) ORDER BY account_id;
