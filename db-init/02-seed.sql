
INSERT INTO books (title, author, release_date) VALUES
    ('The Hobbit', 'J.R.R. Tolkien', '1937-09-21'),
    ('Dune', 'Frank Herbert', '1965-08-01'),
    ('A Game of Thrones', 'George R.R. Martin', '1996-08-01'),
    ('Foundation', 'Isaac Asimov', '1951-06-01'),
    ('The Name of the Wind', 'Patrick Rothfuss', '2007-03-27'),
    ('Neuromancer', 'William Gibson', '1984-07-01'),
    ('Die unendliche Geschichte', 'Michael Ende', '1979-09-01'),
    ('The Left Hand of Darkness', 'Ursula K. Le Guin', '1969-03-01'),
    ('Mistborn: The Final Empire', 'Brandon Sanderson', '2006-07-17'),
    ('The Hitchhiker''s Guide to the Galaxy', 'Douglas Adams', '1979-10-12');



-- book_id = Reihenfolge im books-Seed oben. Manche Bücher bleiben absichtlich ohne Rezension.
INSERT INTO reviews (book_id, author, rating, comment) VALUES
    (1, 'Anna', 5, 'Ein Klassiker, den man immer wieder lesen kann.'),
    (1, 'Ben', 4, 'Schöne Reise, der Anfang zieht sich etwas.'),
    (2, 'Clara', 5, 'Unglaublich dichte Welt.'),
    (2, 'David', 3, 'Spannend, aber viele Begriffe auf einmal.'),
    (2, 'Emre', 5, 'Politik, Ökologie und Abenteuer in einem.'),
    (3, 'Anna', 4, 'Viele Figuren, aber jede lohnt sich.'),
    (6, 'Ben', 2, 'Wichtig für das Genre, mir aber zu verworren.'),
    (10, 'Clara', 5, 'Die Antwort ist 42.');



INSERT INTO movies (title, year, director, editor, cinematographer) VALUES
    ('The Shawshank Redemption', 1994, 'Frank Darabont', 'Richard Francis-Bruce', 'Roger Deakins'),          -- id 1
    ('The Godfather', 1972, 'Francis Ford Coppola', 'William Reynolds', 'Gordon Willis'),                    -- id 2
    ('Pulp Fiction', 1994, 'Quentin Tarantino', 'Sally Menke', 'Andrzej Sekuła'),                            -- id 3
    ('Inception', 2010, 'Christopher Nolan', 'Lee Smith', 'Wally Pfister'),                                  -- id 4
    ('Spirited Away', 2001, 'Hayao Miyazaki', 'Takeshi Seyama', 'Atsushi Okui'),                             -- id 5
    ('Blade Runner', 1982, 'Ridley Scott', 'Terry Rawlings', 'Jordan Cronenweth'),                           -- id 6
    ('Das Leben der Anderen', 2006, 'Florian Henckel von Donnersmarck', 'Patricia Rommel', 'Hagen Bogdanski'), -- id 7
    ('The Matrix', 1999, 'Lana & Lilly Wachowski', 'Zach Staenberg', 'Bill Pope'),                           -- id 8
    ('Parasite', 2019, 'Bong Joon-ho', 'Yang Jin-mo', 'Hong Kyung-pyo'),                                     -- id 9
    ('Back to the Future', 1985, 'Robert Zemeckis', 'Arthur Schmidt', 'Dean Cundey');                        -- id 10

INSERT INTO genres (name) VALUES
    ('Drama'),      -- id 1
    ('Crime'),      -- id 2
    ('Thriller'),   -- id 3
    ('Sci-Fi'),     -- id 4
    ('Action'),     -- id 5
    ('Animation'),  -- id 6
    ('Fantasy'),    -- id 7
    ('Adventure'),  -- id 8
    ('Comedy');     -- id 9

-- (movie_id, genre_id) - die IDs aus den Kommentaren oben
INSERT INTO movie_genres (movie_id, genre_id) VALUES
    (1, 1),                  -- Shawshank: Drama
    (2, 2), (2, 1),          -- Godfather: Crime, Drama
    (3, 2), (3, 3),          -- Pulp Fiction: Crime, Thriller
    (4, 4), (4, 5), (4, 3),  -- Inception: Sci-Fi, Action, Thriller
    (5, 6), (5, 7), (5, 8),  -- Spirited Away: Animation, Fantasy, Adventure
    (6, 4), (6, 3),          -- Blade Runner: Sci-Fi, Thriller
    (7, 1), (7, 3),          -- Das Leben der Anderen: Drama, Thriller
    (8, 4), (8, 5),          -- The Matrix: Sci-Fi, Action
    (9, 3), (9, 1), (9, 9),  -- Parasite: Thriller, Drama, Comedy
    (10, 4), (10, 9), (10, 8); -- Back to the Future: Sci-Fi, Comedy, Adventure

