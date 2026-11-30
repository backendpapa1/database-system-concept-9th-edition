# Lab 02 — Music Streaming Analytics

You are a data analyst at a small music-streaming service. The catalogue team
wants answers from the database, and every question in this lab can be answered
from **one table at a time**. That is the point: get comfortable with `SELECT`,
`WHERE`, `ORDER BY`, and the little predicates before joins enter the picture.

**Book sections:** 3.3.1 (queries on a single relation), 3.4 (rename, strings,
select-list expressions, ordering, predicates), 3.6 (null values).

## Schema

| Table | Columns |
|---|---|
| `artist` | `artist_id`, `name`, `country`, `active_since` |
| `album` | `album_id`, `artist_id`, `title`, `release_date`, `genre` |
| `track` | `track_id`, `album_id`, `title`, `duration_sec`, `explicit` |
| `app_user` | `user_id`, `username`, `country`, `plan`, `signup_date` |
| `play` | `play_id`, `user_id`, `track_id`, `played_at`, `completed` |

`release_date` is nullable (one album is unreleased), and `plan` is one of
`free`, `premium`, `family`.

## Workflow

```bash
cd chapter3/lab02-single-table
./shell.sh
# fill in tasks/01.sql ... tasks/14.sql
./check.sh 08        # check just the task you finished
./check.sh           # or check the whole lab
```

`SKIP` means the task file is still just the prompt comment. It is not a
failure; it just has not been attempted yet.

## Tasks at a glance

| # | Skill |
|---|---|
| 01 | select + multi-key `ORDER BY` |
| 02 | `DISTINCT` |
| 03 | `IS NULL` |
| 04 | `AND` |
| 05 | `LIKE` + `lower()` for case-insensitive matching |
| 06 | arithmetic in the select list + `ROUND` |
| 07 | date range |
| 08 | boolean column + `>` |
| 09 | `NOT` on a boolean |
| 10 | three-key `ORDER BY`, mixed directions |
| 11 | string concatenation with `\|\|` |
| 12 | `BETWEEN` |
| 13 | the `= NULL` trap |
| 14 | ordering by a column you did not select |

## Notes

- `DISTINCT` applies to the whole select list, not to one column.
- In PostgreSQL, `LIKE` is case-sensitive. `lower(title) LIKE '%love%'` is the
  portable way to ignore case.
- `ORDER BY` may use an output alias (`ORDER BY minutes`) and may sort by a
  column that is not in the select list (`ORDER BY signup_date`).
- `BETWEEN 150 AND 240` includes both endpoints.
- Task 13 is deliberately written as `WHERE release_date = NULL`. In SQL, any
  comparison with NULL is *unknown*, never true, so the query returns zero rows.
  That is the correct result. Task 03 is the query you actually want.
