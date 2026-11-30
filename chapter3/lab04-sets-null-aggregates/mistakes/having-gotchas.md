# SQL: Using Renamed Fields (Aliases) in Different Clauses

When you assign an alias to a calculated column using `AS`, you might expect to reuse that alias in other parts of the same query. However, SQL clauses don't all support this.

### Example

```sql
SELECT
    customer_id,
    SUM(amount) AS total_amount
FROM txn
GROUP BY customer_id
HAVING SUM(amount) > 10000;
```

Notice that we use:

```sql
HAVING SUM(amount) > 10000
```

Instead of:

```sql
HAVING total_amount > 10000
```

**Why?**

SQL's logical processing order means `HAVING` is evaluated before the `SELECT` list is used to produce output aliases. Therefore, the alias `total_amount` is not available to `HAVING` in PostgreSQL.

## Where can aliases be used?

| SQL clause | Can use SELECT alias in PostgreSQL? |
|---|---|
| WHERE | No |
| GROUP BY | No (not in PostgreSQL) |
| HAVING | No |
| ORDER BY | Yes |
| SELECT | Yes, in certain expressions through subqueries or other query structures |

### 1. WHERE — Cannot use alias

```sql
SELECT amount * 2 AS doubled_amount
FROM txn
WHERE doubled_amount > 1000; -- Error
```

Correct:

```sql
SELECT amount * 2 AS doubled_amount
FROM txn
WHERE amount * 2 > 1000;
```

### 2. HAVING — Cannot use alias

```sql
SELECT customer_id, SUM(amount) AS total
FROM txn
GROUP BY customer_id
HAVING total > 10000; -- Error
```

Correct:

```sql
SELECT customer_id, SUM(amount) AS total
FROM txn
GROUP BY customer_id
HAVING SUM(amount) > 10000;
```

### 3. GROUP BY — PostgreSQL limitation

```sql
SELECT amount * 2 AS doubled_amount
FROM txn
GROUP BY doubled_amount; -- Error
```

Correct:

```sql
SELECT amount * 2 AS doubled_amount
FROM txn
GROUP BY amount * 2;
```

### 4. ORDER BY — Can use aliases

```sql
SELECT
    customer_id,
    SUM(amount) AS total
FROM txn
GROUP BY customer_id
ORDER BY total DESC;
```

This works because PostgreSQL allows `ORDER BY` to reference output column names and aliases.

## Quick Memory Trick

- `WHERE`: Filter individual rows before grouping. No SELECT aliases.
- `GROUP BY`: Define grouping expressions. No SELECT aliases in PostgreSQL.
- `HAVING`: Filter groups. No SELECT aliases.
- `ORDER BY`: Sort the final output. SELECT aliases are allowed.

**Remember:** If PostgreSQL says a column alias does not exist in `WHERE`, `GROUP BY`, or `HAVING`, repeat the original expression instead.
