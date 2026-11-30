# Neo-Bank — Following the Money

Join accounts, customers, branches, transactions, and loans.

**Dataset:** `chapter3/datasets/bank/`

| Table | Columns |
|---|---|
| `branch` | branch_id, name, city |
| `customer` | customer_id, name, city, phone |
| `account` | account_id, customer_id, branch_id, account_type, balance, opened_on |
| `txn` | txn_id, account_id, txn_time, amount, kind |
| `loan` | loan_id, customer_id, branch_id, amount, status |

**Lab schema:** `drill25` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.4.1.

## Workflow

```bash
cd chapter3/lab25-bank-joins
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List accounts with the customer name and branch name.
   Columns: account_id | customer name | branch name | balance. Order by account_id ascending.
2. List transactions with the branch name and account type.
   Columns: txn_id | branch name | account_type | amount. Order by txn_id ascending.
3. List loans with the customer name and branch name.
   Columns: customer name | branch name | amount. Order by customer name, then amount descending.
4. List accounts with a balance above 200000, with the branch name and account type.
   Columns: branch name | account_type | balance. Order by branch name, then balance descending.
5. List distinct customers who have an account at a branch in a different city from their own.
   Columns: name. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
