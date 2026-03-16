-- =============================================================
--  movies_db.sql
--  Sample Movie Database — Schema, Data & Query Examples
--
--  Author : Jose Alvarez
--  Project: Portfolio – SQL / Database Example
--  Engine : SQLite (compatible with MySQL / PostgreSQL with
--            minor adjustments)
-- =============================================================


-- ─────────────────────────────────────────────
--  SCHEMA
-- ─────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS genres (
    id      INTEGER PRIMARY KEY AUTOINCREMENT,
    name    TEXT    NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS directors (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name   TEXT    NOT NULL,
    nationality TEXT
);

CREATE TABLE IF NOT EXISTS movies (
    id            INTEGER PRIMARY KEY AUTOINCREMENT,
    title         TEXT    NOT NULL,
    release_year  INTEGER NOT NULL,
    rating        REAL    CHECK (rating BETWEEN 0 AND 10),
    duration_min  INTEGER,
    genre_id      INTEGER REFERENCES genres(id),
    director_id   INTEGER REFERENCES directors(id),
    box_office_m  REAL    -- box office in millions USD
);

CREATE TABLE IF NOT EXISTS actors (
    id        INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    birth_year INTEGER
);

-- Many-to-many: a movie can have multiple actors
CREATE TABLE IF NOT EXISTS movie_cast (
    movie_id  INTEGER REFERENCES movies(id),
    actor_id  INTEGER REFERENCES actors(id),
    role_name TEXT,
    PRIMARY KEY (movie_id, actor_id)
);


-- ─────────────────────────────────────────────
--  SEED DATA
-- ─────────────────────────────────────────────

INSERT INTO genres (name) VALUES
    ('Action'),
    ('Drama'),
    ('Sci-Fi'),
    ('Comedy'),
    ('Horror'),
    ('Animation'),
    ('Thriller');

INSERT INTO directors (full_name, nationality) VALUES
    ('Christopher Nolan',   'British-American'),
    ('Quentin Tarantino',   'American'),
    ('Greta Gerwig',        'American'),
    ('James Cameron',       'Canadian'),
    ('Hayao Miyazaki',      'Japanese'),
    ('Jordan Peele',        'American'),
    ('Denis Villeneuve',    'Canadian');

INSERT INTO movies (title, release_year, rating, duration_min, genre_id, director_id, box_office_m) VALUES
    ('Inception',               2010, 8.8, 148, 3, 1,  836.8),
    ('The Dark Knight',         2008, 9.0, 152, 1, 1, 1005.0),
    ('Interstellar',            2014, 8.6, 169, 3, 1,  701.8),
    ('Pulp Fiction',            1994, 8.9, 154, 2, 2,  213.9),
    ('Django Unchained',        2012, 8.4, 165, 1, 2,  425.4),
    ('Barbie',                  2023, 6.9, 114, 4, 3, 1441.7),
    ('Lady Bird',               2017, 7.4,  94, 2, 3,   48.9),
    ('Avatar',                  2009, 7.9, 162, 3, 4, 2923.7),
    ('Titanic',                 1997, 7.9, 194, 2, 4, 2264.7),
    ('Spirited Away',           2001, 8.6, 125, 6, 5,  395.8),
    ('My Neighbor Totoro',      1988, 8.2,  86, 6, 5,   34.9),
    ('Get Out',                 2017, 7.7, 104, 5, 6,  255.4),
    ('Nope',                    2022, 6.8, 130, 5, 6,   88.3),
    ('Dune',                    2021, 8.0, 155, 3, 7,  401.8),
    ('Blade Runner 2049',       2017, 8.0, 164, 3, 7,  259.2);

INSERT INTO actors (full_name, birth_year) VALUES
    ('Leonardo DiCaprio',   1974),
    ('Cillian Murphy',      1976),
    ('Heath Ledger',        1979),
    ('Samuel L. Jackson',   1948),
    ('Margot Robbie',       1990),
    ('Zendaya',             1996),
    ('Timothée Chalamet',   1995),
    ('Ana de Armas',        1988),
    ('Daniel Kaluuya',      1989),
    ('Kate Winslet',        1975);

INSERT INTO movie_cast (movie_id, actor_id, role_name) VALUES
    (1,  1,  'Dom Cobb'),
    (1,  2,  'Robert Fischer'),
    (2,  3,  'The Joker'),
    (2,  2,  'Bruce Wayne'),
    (4,  4,  'Jules Winnfield'),
    (6,  5,  'Barbie'),
    (9,  1,  'Jack Dawson'),
    (9,  10, 'Rose DeWitt'),
    (12, 9,  'Chris Washington'),
    (14, 7,  'Paul Atreides'),
    (14, 6,  'Chani'),
    (15, 8,  'Joi');


-- ─────────────────────────────────────────────
--  EXAMPLE QUERIES
-- ─────────────────────────────────────────────

-- 1. All movies sorted by rating (best first)
SELECT title, release_year, rating
FROM movies
ORDER BY rating DESC;


-- 2. Movies with rating above 8.5
SELECT title, rating
FROM movies
WHERE rating > 8.5
ORDER BY rating DESC;


-- 3. Movies per genre (with genre name)
SELECT g.name AS genre, COUNT(m.id) AS total_movies
FROM genres g
LEFT JOIN movies m ON m.genre_id = g.id
GROUP BY g.name
ORDER BY total_movies DESC;


-- 4. Each movie with its director's full name
SELECT m.title, m.release_year, m.rating, d.full_name AS director
FROM movies m
JOIN directors d ON m.director_id = d.id
ORDER BY m.release_year DESC;


-- 5. Top 5 highest-grossing movies
SELECT title, box_office_m
FROM movies
WHERE box_office_m IS NOT NULL
ORDER BY box_office_m DESC
LIMIT 5;


-- 6. Average rating per director (min 2 movies)
SELECT d.full_name AS director,
       COUNT(m.id)           AS movies_directed,
       ROUND(AVG(m.rating), 2) AS avg_rating
FROM directors d
JOIN movies m ON m.director_id = d.id
GROUP BY d.full_name
HAVING COUNT(m.id) >= 2
ORDER BY avg_rating DESC;


-- 7. Cast list for a specific movie
SELECT m.title, a.full_name AS actor, mc.role_name
FROM movie_cast mc
JOIN movies m ON mc.movie_id = m.id
JOIN actors a ON mc.actor_id = a.id
WHERE m.title = 'Inception';


-- 8. Actors who appear in more than one movie
SELECT a.full_name, COUNT(mc.movie_id) AS appearances
FROM actors a
JOIN movie_cast mc ON a.id = mc.actor_id
GROUP BY a.full_name
HAVING COUNT(mc.movie_id) > 1
ORDER BY appearances DESC;


-- 9. Movies released after 2010 with rating above 7.5
SELECT title, release_year, rating
FROM movies
WHERE release_year > 2010
  AND rating > 7.5
ORDER BY release_year;


-- 10. Total and average box office per director (in millions)
SELECT d.full_name AS director,
       ROUND(SUM(m.box_office_m), 1)  AS total_box_office_m,
       ROUND(AVG(m.box_office_m), 1)  AS avg_box_office_m
FROM directors d
JOIN movies m ON m.director_id = d.id
WHERE m.box_office_m IS NOT NULL
GROUP BY d.full_name
ORDER BY total_box_office_m DESC;
