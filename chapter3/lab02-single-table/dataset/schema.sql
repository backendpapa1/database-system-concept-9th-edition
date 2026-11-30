-- Lab 02: music streaming. Schema only.
-- Loaded into the lab02_music schema by setup/install.sh.

-- Clear any previous lab's tables. This is a lab database; do not point
-- this at a schema that holds data you care about.
SET client_min_messages TO warning;
DROP TABLE IF EXISTS
    restaurant, menu_item, customer, orders, order_item, courier, delivery,
    artist, album, track, app_user, play,
    product, review,
    branch, account, txn, loan,
    airport, flight, passenger, booking, payment
CASCADE;

CREATE TABLE artist (
    artist_id    INT PRIMARY KEY,
    name         VARCHAR(60) NOT NULL,
    country      VARCHAR(40),
    active_since INT
);

CREATE TABLE album (
    album_id     INT PRIMARY KEY,
    artist_id    INT NOT NULL REFERENCES artist(artist_id),
    title        VARCHAR(80) NOT NULL,
    release_date DATE,
    genre        VARCHAR(30) NOT NULL
);

CREATE TABLE track (
    track_id     INT PRIMARY KEY,
    album_id     INT NOT NULL REFERENCES album(album_id),
    title        VARCHAR(80) NOT NULL,
    duration_sec INT NOT NULL CHECK (duration_sec > 0),
    explicit     BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE app_user (
    user_id     INT PRIMARY KEY,
    username    VARCHAR(40) NOT NULL UNIQUE,
    country     VARCHAR(40) NOT NULL,
    plan        VARCHAR(20) NOT NULL CHECK (plan IN ('free', 'premium', 'family')),
    signup_date DATE NOT NULL
);

CREATE TABLE play (
    play_id   BIGINT PRIMARY KEY,
    user_id   INT NOT NULL REFERENCES app_user(user_id),
    track_id  INT NOT NULL REFERENCES track(track_id),
    played_at TIMESTAMP NOT NULL,
    completed BOOLEAN NOT NULL DEFAULT TRUE
);
