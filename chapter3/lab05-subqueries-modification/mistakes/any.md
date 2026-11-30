# SQL: ANY and ALL Operators

`ANY` and `ALL` are used with comparison operators to compare a value against multiple values returned by a subquery.

## 1. ANY

`ANY` means **at least one comparison must be TRUE**.

Example:

```sql
SELECT loan_id, amount
FROM loan
WHERE amount > ANY (
    SELECT amount
    FROM loan
    WHERE branch_id = 1
);
```

This returns loans whose amount is greater than at least one loan amount from branch 1.

## 2. ALL

`ALL` means **every comparison must be TRUE**.

Example:

```sql
SELECT loan_id, amount
FROM loan
WHERE amount > ALL (
    SELECT amount
    FROM loan
    WHERE branch_id = 1
);
```

This returns loans whose amount is greater than every loan amount from branch 1.

## 3. Comparison Operators

| Expression | Meaning |
|---|---|
| `> ANY` | Greater than at least one value. |
| `> ALL` | Greater than every value. |
| `< ANY` | Less than at least one value. |
| `< ALL` | Less than every value. |
| `= ANY` | Equal to at least one value. |
| `<> ALL` | Not equal to every value. |

## 4. ANY vs ALL Example

Suppose a subquery returns:

`10, 20, 30`

Consider the value `25`.

| Expression | Result | Explanation |
|---|---|---|
| `25 > ANY (10,20,30)` | TRUE | Greater than 10 and 20. |
| `25 > ALL (10,20,30)` | FALSE | Not greater than 30. |
| `25 < ANY (10,20,30)` | TRUE | Less than 30. |
| `25 < ALL (10,20,30)` | FALSE | Not less than 10. |

## 5. Relationship with MIN and MAX

For non-NULL values and a non-empty result set:

- `> ANY` is equivalent to `> MIN()`.
- `> ALL` is equivalent to `> MAX()`.
- `< ANY` is equivalent to `< MAX()`.
- `< ALL` is equivalent to `< MIN()`.

These equivalences need care when NULLs or empty result sets are involved.

### Quick Memory Trick

- **ANY = At least one must satisfy the condition.**
- **ALL = Every value must satisfy the condition.**

Remember: `ANY` is less restrictive; `ALL` is more restrictive.
