# Music Streaming — Counts and Averages

GROUP BY, HAVING, and aggregates over the catalogue and the play log.

**Dataset:** `chapter3/datasets/music/`

| Table | Columns |
|---|---|
| `artist` | artist_id, name, country, active_since |
| `album` | album_id, artist_id, title, release_date, genre |
| `track` | track_id, album_id, title, duration_sec, explicit |
| `app_user` | user_id, username, country, plan, signup_date |
| `play` | play_id, user_id, track_id, played_at, completed |

**Lab schema:** `drill14` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.7.

## Workflow

```bash
cd chapter3/lab14-music-aggregates
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Count the tracks per album, using the album title.
   Columns: album title | n. Order by n descending, then title ascending.
2. Show the average track duration per genre, rounded to 1 decimal.
   Columns: genre | avg_duration. Order by genre ascending.
3. Show the number of plays per user.
   Columns: username | n. Order by n descending, then username ascending.
4. List albums that have more than 2 tracks.
   Columns: album title | n. Order by n descending, then title ascending.
5. List users with more than 3 plays.
   Columns: username | n. Order by n descending, then username ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
