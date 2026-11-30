# Music Streaming — Catalogue Basics

Single-table filters and ordering on the streaming catalogue. One user in this copy has never played anything.

**Dataset:** `chapter3/datasets/music/`

| Table | Columns |
|---|---|
| `artist` | artist_id, name, country, active_since |
| `album` | album_id, artist_id, title, release_date, genre |
| `track` | track_id, album_id, title, duration_sec, explicit |
| `app_user` | user_id, username, country, plan, signup_date |
| `play` | play_id, user_id, track_id, played_at, completed |

**Lab schema:** `drill12` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.1, 3.4, 3.6.

## Workflow

```bash
cd chapter3/lab12-music-select
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List tracks longer than 4 minutes (240 seconds).
   Columns: title | duration_sec. Order by duration descending, then title ascending.
2. List each distinct album genre once.
   Columns: genre. Order by genre ascending.
3. List users on the premium plan.
   Columns: username | country. Order by username ascending.
4. List tracks whose title contains 'love', regardless of case.
   Columns: title. Order by title ascending.
5. List plays that were not completed.
   Columns: play_id | user_id | played_at. Order by played_at ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
