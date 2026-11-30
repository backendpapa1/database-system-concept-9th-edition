# Neo-Bank — Branch Totals

Aggregates, GROUP BY and HAVING across balances, loans, and transactions.

**Dataset:** `chapter3/datasets/bank/`

| Table | Columns |
|---|---|
| `branch` | branch_id, name, city |
| `customer` | customer_id, name, city, phone |
| `account` | account_id, customer_id, branch_id, account_type, balance, opened_on |
| `txn` | txn_id, account_id, txn_time, amount, kind |
| `loan` | loan_id, customer_id, branch_id, amount, status |

**Lab schema:** `drill26` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.7.

## Workflow

```bash
cd chapter3/lab26-bank-aggregates
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Show the total balance per account type.
   Columns: account_type | total. Order by account_type ascending.
2. Show the average loan amount per status, rounded to 2 decimals.
   Columns: status | avg_amount. Order by status ascending.
3. Show the number of accounts per branch, using the branch name.
   Columns: branch name | n. Order by n descending, then name ascending.
4. List branches whose total loan amount is greater than 500000.
   Columns: branch_id | total. Order by total descending, then branch_id ascending.
5. Show the total transaction amount per kind.
   Columns: kind | total. Order by kind ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
