# SQL Notes: Self-Joins, Cartesian Products, Cross Joins, and Pair Filtering

## 1. Understanding the Three Stages of a Query

A basic SQL query performs three main jobs:

| Stage | SQL keyword | Purpose |
|---|---|---|
| Combine | `FROM` | Determines which tables or row sets are involved. |
| Filter | `WHERE` | Removes rows that do not satisfy conditions. |
| Shape | `SELECT` | Chooses, renames, or calculates the output columns. |

Example:

```sql
SELECT name, city
FROM customer
WHERE city = 'Lagos';
```

- `FROM customer`: identifies the table.
- `WHERE city = 'Lagos'`: filters customers to Lagos.
- `SELECT name, city`: determines what appears in the result.

**Key idea:** SQL combines data, filters it, and then presents the requested result.

---

## 2. Cartesian Product

A Cartesian product combines every row from one table with every row from another table.

Consider two tables.

**Customer**

| customer_id | name |
|---:|---|
| 1 | Alice |
| 2 | Bob |
| 3 | Cara |

**Product**

| product_id | name |
|---:|---|
| 101 | Laptop |
| 102 | Phone |

Query:

```sql
SELECT *
FROM customer, product;
```

Result:

| customer | product |
|---|---|
| Alice | Laptop |
| Alice | Phone |
| Bob | Laptop |
| Bob | Phone |
| Cara | Laptop |
| Cara | Phone |

Every customer is paired with every product.

The number of resulting rows is:

\[
|A| \times |B|
\]

In this example:

\[
3 \times 2 = 6
\]

### Important

A Cartesian product does not look for matching values. It simply generates every possible combination.

---

## 3. CROSS JOIN

`CROSS JOIN` is the explicit SQL syntax for a Cartesian product.

These two queries have the same meaning:

**Comma-separated syntax:**

```sql
SELECT *
FROM customer, product;
```

**Explicit CROSS JOIN syntax:**

```sql
SELECT *
FROM customer
CROSS JOIN product;
```

Both produce every possible customer-product combination.

---

## 4. What Is a Self-Join?

A self-join occurs when a table is used twice in the same query so that its rows can be compared with one another.

For example, suppose we want to find customers who live in the same city.

We need to compare each customer against other customers.

We can reference the same table twice:

```sql
FROM customer AS c1, customer AS c2
```

Here:

- `c1` is an alias representing the first reference to the customer table.
- `c2` is an alias representing the second reference to the customer table.

They are not separate physical tables. They are two references to the same table.

### Why use aliases?

Aliases allow SQL to distinguish between the two references.

For example:

```sql
c1.customer_id
c2.customer_id
```

These refer to the customer ID from the first and second table references respectively.

### How many combinations?

If the customer table contains three records:

\[
3 \times 3 = 9
\]

The Cartesian product of the table with itself produces nine combinations.

| c1.customer_id | c2.customer_id |
|---:|---:|
| 1 | 1 |
| 1 | 2 |
| 1 | 3 |
| 2 | 1 |
| 2 | 2 |
| 2 | 3 |
| 3 | 1 |
| 3 | 2 |
| 3 | 3 |

This is the foundation of a self-join.

---

## 5. Filtering a Self-Join

Consider this customer table:

| customer_id | name | city |
|---:|---|---|
| 1 | Alice | Lagos |
| 2 | Bob | Lagos |
| 3 | Cara | Lagos |
| 4 | David | Abuja |

Suppose the task is:

**Find every pair of different customers who live in the same city.**

We need two conditions.

### Condition 1: Customers must live in the same city

```sql
WHERE c1.city = c2.city
```

This removes combinations involving customers from different cities.

However, it still allows:

- A customer to be paired with themselves.
- The same pair to appear in reverse order.

### Condition 2: The first customer ID must be smaller

```sql
AND c1.customer_id < c2.customer_id
```

This solves both problems.

Why?

- A customer cannot have an ID smaller than their own ID.
- Between two different IDs, only one can be smaller.

The resulting pairs for Lagos are:

| customer1 | customer2 |
|---:|---:|
| 1 | 2 |
| 1 | 3 |
| 2 | 3 |

David is excluded because no other customer lives in Abuja.

---

## 6. Why `<` Is Better Than `<>`

Consider these three conditions:

| Condition | Effect |
|---|---|
| `c1.customer_id = c2.customer_id` | Keeps only self-pairs. |
| `c1.customer_id <> c2.customer_id` | Removes self-pairs but keeps both pair directions. |
| `c1.customer_id < c2.customer_id` | Removes self-pairs and duplicate reverse pairs. |

For example, with customers 1 and 2:

Using `<>`:

```text
(1,2)
(2,1)
```

Using `<`:

```text
(1,2)
```

The strict less-than condition ensures each unordered pair appears exactly once.

Using `>` would also work, but it would reverse the ordering of the IDs.

Using `<=` would allow self-pairs, so it is not suitable.

---

## 7. Explicit JOIN vs. Implicit JOIN

SQL supports two common ways of writing inner joins.

### Implicit JOIN (comma-separated syntax)

```sql
SELECT *
FROM customer c1, customer c2
WHERE c1.city = c2.city;
```

### Explicit JOIN

```sql
SELECT *
FROM customer c1
JOIN customer c2
    ON c1.city = c2.city;
```

Both produce the same matching rows in this example.

The difference is how the relationship is expressed.

| Implicit JOIN | Explicit JOIN |
|---|---|
| Uses commas between tables | Uses the `JOIN` keyword |
| Matching condition goes in `WHERE` | Matching condition goes in `ON` |
| Older SQL style | Modern, clearer style |

For inner joins, the matching condition can be expressed in either location without changing the result.

### An important exception: OUTER JOIN

With outer joins, `ON` and `WHERE` are not generally interchangeable.

For example:

```sql
SELECT *
FROM customer c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;
```

This preserves customers who have no orders.

Moving a condition on `o` into the `WHERE` clause can remove those customers and effectively turn the result into an inner join.

**Remember:** The equivalence between `ON` and `WHERE` applies to inner joins, not every type of join.

---

## 8. The General Pair-Finding Pattern

Whenever a task says:

"Find pairs of different records that share a particular property."

Think about using a self-join.

General pattern:

```sql
SELECT ...
FROM table_name a, table_name b
WHERE a.shared_property = b.shared_property
  AND a.primary_key < b.primary_key;
```

Examples:

**Customers who joined on the same date:**

```sql
SELECT
    a.customer_id,
    b.customer_id,
    a.joined_on
FROM customer a, customer b
WHERE a.joined_on = b.joined_on
  AND a.customer_id < b.customer_id;
```

**Products in the same category:**

```sql
SELECT
    a.product_id,
    b.product_id,
    a.category
FROM product a, product b
WHERE a.category = b.category
  AND a.product_id < b.product_id;
```

**Customers who bought the same product:**

This requires comparing order records through `order_item` and the customer/order relationships. The same pair-filtering principle applies, but the matching conditions depend on the schema.

---

## 9. Two Important Things to Watch

### NULL values

In SQL:

```sql
NULL = NULL
```

does not evaluate to TRUE. It evaluates to UNKNOWN.

Therefore:

```sql
WHERE a.city = b.city
```

will not match two rows whose city values are both NULL.

In PostgreSQL, use:

```sql
a.city IS NOT DISTINCT FROM b.city
```

when two NULL values should count as equal.

### Performance

A Cartesian product of two tables containing `n` and `m` rows has `n × m` combinations.

For a self-join, that is `n²` combinations before filtering.

However, PostgreSQL's query planner can optimize join operations. It does not necessarily materialize the entire Cartesian product in memory.

The number of matching pairs can still become large.

For a city containing `n` customers, the number of unique pairs is:

\[
\frac{n(n-1)}{2}
\]

For 1,000 customers in one city:

\[
\frac{1000 \times 999}{2} = 499,500
\]

That is nearly half a million pairs.

---

## 10. Complete Solution to the Customer Pair Exercise

```sql
SELECT
    c1.city,
    c1.customer_id AS customer1,
    c2.customer_id AS customer2
FROM customer AS c1, customer AS c2
WHERE c1.city = c2.city
  AND c1.customer_id < c2.customer_id
ORDER BY
    c1.city ASC,
    customer1 ASC,
    customer2 ASC;
```

### Read the query in stages

**FROM — Combine**

```sql
FROM customer AS c1, customer AS c2
```

Create combinations between two references to the customer table.

**WHERE — Filter**

```sql
WHERE c1.city = c2.city
```

Keep customers who live in the same city.

```sql
AND c1.customer_id < c2.customer_id
```

Keep distinct pairs only once.

**SELECT — Shape**

```sql
SELECT
    c1.city,
    c1.customer_id AS customer1,
    c2.customer_id AS customer2
```

Return the requested columns and assign readable names.

**ORDER BY — Sort**

```sql
ORDER BY c1.city, customer1, customer2;
```

Sort the final result.

---

## Quick Revision

| Term | Remember this |
|---|---|
| Cartesian product | Every row paired with every other row from the participating tables. |
| CROSS JOIN | Explicit SQL syntax for a Cartesian product. |
| Self-join | Using the same table twice to compare its rows. |
| Alias | A temporary name for a table reference. |
| Implicit JOIN | Comma-separated tables with matching conditions in `WHERE`. |
| Explicit JOIN | Uses `JOIN` and `ON` to express the relationship. |
| `<` pair trick | Removes self-pairs and duplicate reverse pairs. |

### The most important pattern

```sql
FROM table
