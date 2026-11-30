# Neo-Bank — Accounts, Loans, and Sets

UNION, INTERSECT and EXCEPT over account and loan customers, plus a NULL check.

**Dataset:** `chapter3/datasets/bank/`

| Table | Columns |
|---|---|
| `branch` | branch_id, name, city |
| `customer` | customer_id, name, city, phone |
| `account` | account_id, customer_id, branch_id, account_type, balance, opened_on |
| `txn` | txn_id, account_id, txn_time, amount, kind |
| `loan` | loan_id, customer_id, branch_id, amount, status |

**Lab schema:** `drill27` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.5, 3.6.

## Workflow

```bash
cd chapter3/lab27-bank-sets-nulls
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List customer ids that have an account but no loan.
   Use EXCEPT.
   Columns: customer_id. Order by customer_id ascending.
2. List customer ids that have a loan but no account.
   Use EXCEPT.
   Columns: customer_id. Order by customer_id ascending.
3. List customer ids that have both an account and a loan.
   Use INTERSECT.
   Columns: customer_id. Order by customer_id ascending.
4. List customer ids that have an account or a loan.
   Use UNION.
   Columns: customer_id. Order by customer_id ascending.
5. List customers with no phone number.
   Columns: name | city. Order by city ascending, then name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
