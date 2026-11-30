# Music Streaming — Countries, Unions, and NULLs

Set operations over artist and user countries, plus an IS NULL query for unreleased albums.

**Dataset:** `chapter3/datasets/music/`

| Table | Columns |
|---|---|
| `artist` | artist_id, name, country, active_since |
| `album` | album_id, artist_id, title, release_date, genre |
| `track` | track_id, album_id, title, duration_sec, explicit |
| `app_user` | user_id, username, country, plan, signup_date |
| `play` | play_id, user_id, track_id, played_at, completed |

**Lab schema:** `drill15` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.5, 3.6.

## Workflow

```bash
cd chapter3/lab15-music-sets-nulls
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List countries that appear in both artist and app_user.
   Columns: country. Order by country ascending.
2. List countries that have users but no artists.
   Columns: country. Order by country ascending.
3. List every country from artist or app_user, once each.
   Columns: country. Order by country ascending.
4. List every country value from artist and from app_user, keeping duplicates.
   Columns: country. Order by country ascending.
5. List albums whose release date is unknown.
   Columns: title. Order by title ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
