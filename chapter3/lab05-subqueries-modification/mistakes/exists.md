# SQL: The EXISTS Operator

`EXISTS` checks whether a subquery returns **at least one row**.

- Returns `TRUE` if the subquery produces one or more rows.
- Returns `FALSE` if the subquery produces no rows.

It is commonly used to check whether a related record exists in another table.

## 1. Basic Syntax

```sql
SELECT columns
FROM table1
WHERE EXISTS (
    SELECT 1
    FROM table2
    WHERE condition
);
```

`SELECT 1` is commonly used because `EXISTS` only cares whether a row exists, not what value the subquery returns.

## 2. Example: Customers Who Have an Account

```sql
SELECT c.customer_id, c.name
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM account a
    WHERE a.customer_id = c.customer_id
);
```

**Explanation:**

For each customer, SQL checks whether at least one matching account exists.

- If an account exists → customer is returned.
- If no account exists → customer is excluded.

## 3. NOT EXISTS

`NOT EXISTS` checks whether a subquery returns no rows.

Example: Find customers who do not have an account.

```sql
SELECT c.customer_id, c.name
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM account a
    WHERE a.customer_id = c.customer_id
);
```

- Matching account exists → customer excluded.
- No matching account → customer returned.

## 4. EXISTS vs IN

Both can be used to check membership, but they express the logic differently.

**Using IN:**

```sql
SELECT customer_id
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM account
);
```

**Using EXISTS:**

```sql
SELECT c.customer_id
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM account a
    WHERE a.customer_id = c.customer_id
);
```

Both return customers who have accounts.

## 5. Important Things to Remember

1. `EXISTS` checks for the existence of rows, not the actual values returned.
2. `SELECT 1` is conventional inside an EXISTS subquery.
3. The subquery often references the outer query through a correlated condition.
4. `NOT EXISTS` is useful for finding records without matching records in another table.
5. `EXISTS` does not duplicate outer rows when multiple matching records exist.

### Quick Memory Trick

- `EXISTS` = Does at least one matching row exist?
- `NOT EXISTS` = Does no matching row exist?

**Think of EXISTS as a yes/no question, not a data-retrieval operation.**
