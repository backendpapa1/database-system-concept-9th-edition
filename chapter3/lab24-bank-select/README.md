# Neo-Bank — Ledger Basics

Single-table filters and ordering over branches, customers, accounts, transactions, and loans.

**Dataset:** `chapter3/datasets/bank/`

| Table | Columns |
|---|---|
| `branch` | branch_id, name, city |
| `customer` | customer_id, name, city, phone |
| `account` | account_id, customer_id, branch_id, account_type, balance, opened_on |
| `txn` | txn_id, account_id, txn_time, amount, kind |
| `loan` | loan_id, customer_id, branch_id, amount, status |

**Lab schema:** `drill24` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.1, 3.4, 3.6.

## Workflow

```bash
cd chapter3/lab24-bank-select
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List customers who live in Lagos.
   Columns: name | city. Order by name ascending.
2. List accounts with a balance above 300000.
   Columns: account_id | balance. Order by balance descending.
3. List each distinct account type once.
   Columns: account_type. Order by account_type ascending.
4. List active loans.
   Columns: loan_id | amount. Order by amount descending.
5. List credit transactions of at least 100000.
   Columns: txn_id | amount. Order by amount descending, then txn_id ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
