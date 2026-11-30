# Music Streaming — Listening Report

A mixed report: genre listening time, artist breadth per user, unplayed albums, and the most-played tracks.

**Dataset:** `chapter3/datasets/music/`

| Table | Columns |
|---|---|
| `artist` | artist_id, name, country, active_since |
| `album` | album_id, artist_id, title, release_date, genre |
| `track` | track_id, album_id, title, duration_sec, explicit |
| `app_user` | user_id, username, country, plan, signup_date |
| `play` | play_id, user_id, track_id, played_at, completed |

**Lab schema:** `drill17` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.7, 3.8.

## Workflow

```bash
cd chapter3/lab17-music-challenge
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. For each genre, show the total play time (sum of track durations for every play).
   Columns: genre | total_seconds. Order by total_seconds descending, then genre ascending.
2. List users who have played tracks by at least 3 different artists.
   Columns: username | n. Order by username ascending.
3. List albums with no plays.
   Columns: album title. Order by title ascending.
4. List the most-played track(s), including ties.
   Columns: title | n. Order by title ascending.
5. For each user, show the number of distinct genres they have played.
   Columns: username | n. Order by username ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
