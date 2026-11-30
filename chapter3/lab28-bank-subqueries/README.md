# Neo-Bank — Nested Questions

Scalar, IN, NOT IN and correlated subqueries over the bank ledger.

**Dataset:** `chapter3/datasets/bank/`

| Table | Columns |
|---|---|
| `branch` | branch_id, name, city |
| `customer` | customer_id, name, city, phone |
| `account` | account_id, customer_id, branch_id, account_type, balance, opened_on |
| `txn` | txn_id, account_id, txn_time, amount, kind |
| `loan` | loan_id, customer_id, branch_id, amount, status |

**Lab schema:** `drill28` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.8.

## Workflow

```bash
cd chapter3/lab28-bank-subqueries
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List accounts whose balance is above the average account balance.
   Columns: account_id | balance. Order by account_id ascending.
2. List customers who have never taken a loan.
   Columns: name. Order by name ascending.
3. List distinct customers with a loan larger than the average loan amount.
   Columns: name. Order by name ascending.
4. Find the branch(es) with the most accounts.
   Columns: branch name | n. Order by name ascending.
5. List distinct customers with an account at the branch that has the highest total balance.
   Columns: name. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
