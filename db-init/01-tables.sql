CREATE TABLE books ( 
    id serial primary key, 
    title varchar NOT NULL, 
    author varchar NOT NULL,
    release_date DATE
);

-- Jede Kombination aus Titel + Autor nur einmal, ohne Rücksicht auf Groß-/Kleinschreibung.
-- Leerzeichen am Rand entfernt schon der Service vor dem Insert.
CREATE UNIQUE INDEX books_title_author_unique ON books (lower(title), lower(author));

-- Eine Rezension gehört zu genau einem Buch (1:n). Wird das Buch gelöscht, gehen seine Rezensionen mit.
CREATE TABLE reviews (
    id serial primary key,
    book_id integer NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    author varchar NOT NULL,
    rating integer NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment text NOT NULL
);

-- Für Fremdschlüssel legt Postgres keinen Index an; wir suchen aber immer nach book_id.
CREATE INDEX reviews_book_id_index ON reviews (book_id);

-- Crew gehört genau zu einem Film (1:1) -> direkt als Spalten in movies
CREATE TABLE movies (
    id serial primary key,
    title varchar NOT NULL,
    year integer NOT NULL,
    director varchar NOT NULL,
    editor varchar NOT NULL,
    cinematographer varchar NOT NULL
);

-- Jedes Genre gibt es nur einmal
CREATE TABLE genres (
    id serial primary key,
    name varchar NOT NULL UNIQUE
);

-- n:m-Beziehung: ein Film hat mehrere Genres, ein Genre gehört zu mehreren Filmen
-- jede Zeile = "Film X hat Genre Y"
CREATE TABLE movie_genres (
    movie_id integer NOT NULL REFERENCES movies(id) ON DELETE CASCADE,
    genre_id integer NOT NULL REFERENCES genres(id) ON DELETE CASCADE,
    PRIMARY KEY (movie_id, genre_id)   -- dieselbe Kombination darf nur einmal vorkommen
);