# Music Streaming — Tracks, Albums, Artists

Join the catalogue across tracks, albums, artists, users, and plays.

**Dataset:** `chapter3/datasets/music/`

| Table | Columns |
|---|---|
| `artist` | artist_id, name, country, active_since |
| `album` | album_id, artist_id, title, release_date, genre |
| `track` | track_id, album_id, title, duration_sec, explicit |
| `app_user` | user_id, username, country, plan, signup_date |
| `play` | play_id, user_id, track_id, played_at, completed |

**Lab schema:** `drill13` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.4.1.

## Workflow

```bash
cd chapter3/lab13-music-joins
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List tracks with their album title and artist name.
   Columns: track title | album title | artist name. Order by track title ascending.
2. List albums by Nigerian artists.
   Columns: album title | artist name. Order by album title ascending.
3. List plays with the username and track title.
   Columns: play_id | username | track title. Order by play_id ascending.
4. List artists with at least one track longer than 270 seconds, once each.
   Columns: artist name. Order by name ascending.
5. List the distinct usernames of users who played a track from the album 'SOS'.
   Columns: username. Order by username ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
