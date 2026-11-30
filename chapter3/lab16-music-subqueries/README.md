# Music Streaming — Nested Questions

Scalar, IN, NOT EXISTS and correlated subqueries over the catalogue.

**Dataset:** `chapter3/datasets/music/`

| Table | Columns |
|---|---|
| `artist` | artist_id, name, country, active_since |
| `album` | album_id, artist_id, title, release_date, genre |
| `track` | track_id, album_id, title, duration_sec, explicit |
| `app_user` | user_id, username, country, plan, signup_date |
| `play` | play_id, user_id, track_id, played_at, completed |

**Lab schema:** `drill16` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.8.

## Workflow

```bash
cd chapter3/lab16-music-subqueries
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List tracks longer than the average track duration.
   Columns: title | duration_sec. Order by duration descending, then title ascending.
2. List users who have never played a track.
   Columns: username. Order by username ascending.
3. List artists with at least one album in the 'R&B' genre, once each.
   Columns: artist name. Order by name ascending.
4. List albums that have at least one track and whose every track is longer than 200 seconds.
   Columns: album title. Order by title ascending.
5. Find the user(s) with the most plays.
   Columns: username. Order by username ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
