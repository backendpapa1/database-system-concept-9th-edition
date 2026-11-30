# SQL: Why `IS` and `=` Are Not Interchangeable

In PostgreSQL, use `=` to compare ordinary values such as strings, numbers, and dates.

### Incorrect

```sql
WHERE city IS 'Abuja';
```

### Correct

```sql
WHERE city = 'Abuja';
```

### Why?

The `=` operator checks whether two values are equal.

The `IS` operator is primarily used for special SQL tests, particularly checking for NULL values and Boolean conditions.

### Examples

| Expression | Purpose |
|---|---|
| `city = 'Abuja'` | Checks whether city equals Abuja. |
| `city <> 'Abuja'` | Checks whether city is not Abuja. |
| `city IS NULL` | Checks whether city has no value (NULL). |
| `city IS NOT NULL` | Checks whether city has a value. |
| `active IS TRUE` | Checks whether a Boolean column is TRUE. |
| `active IS FALSE` | Checks whether a Boolean column is FALSE. |

### Remember

- `=` → Compare ordinary values.
- `<>` → Not equal.
- `IS NULL` → Check for missing values.
- `IS NOT NULL` → Check for non-NULL values.
- `IS TRUE` / `IS FALSE` → Test Boolean values.

**Memory trick:** Use `=` for equality; use `IS` for special SQL conditions such as NULL and Boolean tests.
