# Neo-Bank — Risk and Finance Review

A mixed report: branch balances, high-value customers, missing loans, and the largest borrower.

**Dataset:** `chapter3/datasets/bank/`

| Table | Columns |
|---|---|
| `branch` | branch_id, name, city |
| `customer` | customer_id, name, city, phone |
| `account` | account_id, customer_id, branch_id, account_type, balance, opened_on |
| `txn` | txn_id, account_id, txn_time, amount, kind |
| `loan` | loan_id, customer_id, branch_id, amount, status |

**Lab schema:** `drill29` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.7, 3.8.

## Workflow

```bash
cd chapter3/lab29-bank-challenge
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Show total account balance per branch, using the branch name.
   Columns: branch name | total. Order by total descending, then name ascending.
2. List customers whose total account balance is above 500000.
   Columns: name | total. Order by total descending, then name ascending.
3. List branches with no loans.
   Columns: branch name. Order by name ascending.
4. Find the customer(s) with the largest total loan amount.
   Columns: name | total. Order by name ascending.
5. For each account type, show the number of accounts and the total balance.
   Columns: account_type | n | total. Order by account_type ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
