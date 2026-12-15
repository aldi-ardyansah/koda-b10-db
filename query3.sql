CREATE TABLE IF NOT EXISTS directors (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS actors (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS movies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    release_date TIMESTAMP,
    rating FLOAT,
    director_id INT REFERENCES directors(id),
    genre_id INT REFERENCES genres(id)
);

CREATE TABLE IF NOT EXISTS movies_actors (
    movie_id INT REFERENCES movies(id),
    actor_id INT REFERENCES actors(id),
    role VARCHAR(100),
    PRIMARY KEY (movie_id, actor_id)
);

INSERT INTO directors (first_name, last_name) VALUES
('Frank', 'Darabont'),
('Francis Ford', 'Coppola'),
('Christopher', 'Nolan'),
('Sidney', 'Lumet'),
('Peter', 'Jackson'),
('Steven', 'Spielberg'),
('Quentin', 'Tarantino'),
('Sergio', 'Leone'),
('Robert', 'Zemeckis'),
('David', 'Fincher'),
('Irvin', 'Kershner'),
('Lana', 'Wachowski'),
('Martin', 'Scorsese'),
('Jonathan', 'Demme'),
('Akira', 'Kurosawa'),
('Frank', 'Capra'),
('Roberto', 'Benigni'),
('James', 'Cameron'),
('Hayao', 'Miyazaki'),
('Bong', 'Joon-ho'),
('Roman', 'Polanski'),
('Ridley', 'Scott'),
('Andrew', 'Stanton'),
('Fernando', 'Meirelles'),
('Damien', 'Chazelle'),
('Thomas', 'Vinterberg'),
('Billy', 'Wilder'),
('Stanley', 'Kubrick'),
('Mel', 'Gibson'),
('Gus', 'Van Sant'),
('Tony', 'Kaye'),
('Luc', 'Besson'),
('Chan-wook', 'Park'),
('David', 'Lean'),
('Charles', 'Chaplin'),
('Alfred', 'Hitchcock'),
('Wolfgang', 'Petersen'),
('George', 'Lucas'),
('Lee', 'Unkrich'),
('Makoto', 'Shinkai'),
('Rajkumar', 'Hirani'),
('Vittorio', 'De Sica'),
('Michael', 'Curtiz'),
('Elem', 'Klimov'),
('Darren', 'Aronofsky'),
('John', 'Lasseter'),
('Joseph', 'Kosinski');

INSERT INTO genres (name) VALUES
('Drama'),
('Crime'),
('Action'),
('Adventure'),
('Fantasy'),
('Western'),
('Romance'),
('Science Fiction'),
('Thriller'),
('War'),
('Biography'),
('History'),
('Mystery'),
('Animation'),
('Comedy'),
('Family'),
('Horror'),
('Music'),
('Musical'),
('Film-Noir');

INSERT INTO actors (first_name, last_name) VALUES
('Tim', 'Robbins'),
('Morgan', 'Freeman'),
('Bob', 'Gunton'),
('Marlon', 'Brando'),
('Al', 'Pacino'),
('James', 'Caan'),
('Christian', 'Bale'),
('Heath', 'Ledger'),
('Aaron', 'Eckhart'),
('Henry', 'Fonda'),
('Lee', 'J. Cobb'),
('Martin', 'Balsam'),
('Elijah', 'Wood'),
('Viggo', 'Mortensen'),
('Ian', 'McKellen'),
('Liam', 'Neeson'),
('Ben', 'Kingsley'),
('Ralph', 'Fiennes'),
('John', 'Travolta'),
('Samuel', 'L. Jackson'),
('Uma', 'Thurman'),
('Leonardo', 'DiCaprio'),
('Tom', 'Hanks'),
('Robin', 'Wright'),
('Matt', 'Damon'),
('Tom', 'Hardy'),
('Joseph', 'Gordon-Levitt'),
('Keanu', 'Reeves'),
('Laurence', 'Fishburne'),
('Carrie-Anne', 'Moss'),
('Ray', 'Liotta'),
('Robert', 'De Niro'),
('Joe', 'Pesci'),
('Matthew', 'McConaughey'),
('Anne', 'Hathaway'),
('Jessica', 'Chastain'),
('Jack', 'Nicholson'),
('Louise', 'Fletcher'),
('Brad', 'Pitt'),
('Edward', 'Norton'),
('Jodie', 'Foster'),
('Anthony', 'Hopkins'),
('Toshiro', 'Mifune'),
('Takashi', 'Shimura'),
('Matt', 'LeBlanc'),
('Giuseppe', 'Tornatore'),
('Roberto', 'Benigni'),
('Christian', 'Bale'),
('Elliot', 'Page'),
('Mads', 'Mikkelsen'),
('J.K.', 'Simmons'),
('Miles', 'Teller'),
('Hugh', 'Jackman'),
('Scarlett', 'Johansson'),
('Joaquin', 'Phoenix'),
('Cillian', 'Murphy'),
('Robert', 'Downey Jr.'),
('Emily', 'Blunt'),
('Mark', 'Hamill'),
('Harrison', 'Ford'),
('Carrie', 'Fisher'),
('Sigourney', 'Weaver'),
('Michael', 'Biehn'),
('Arnold', 'Schwarzenegger'),
('Linda', 'Hamilton'),
('Ellen', 'Burstyn'),
('Ryan', 'Gosling'),
('Emma', 'Stone'),
('Aamir', 'Khan'),
('R.', 'Madhavan'),
('Sharman', 'Joshi');

INSERT INTO movies
(title, release_date, rating, director_id, genre_id)
VALUES
('The Shawshank Redemption', '1994-01-01', 9.3, 1, 1),
('The Godfather', '1972-01-01', 9.2, 2, 2),
('The Dark Knight', '2008-01-01', 9.0, 3, 3),
('The Godfather Part II', '1974-01-01', 9.0, 2, 2),
('12 Angry Men', '1957-01-01', 9.0, 4, 1),
('The Lord of the Rings: The Return of the King', '2003-01-01', 9.0, 5, 4),
('Schindler''s List', '1993-01-01', 9.0, 6, 10),
('Pulp Fiction', '1994-01-01', 8.9, 7, 2),
('The Lord of the Rings: The Fellowship of the Ring', '2001-01-01', 8.9, 5, 4),
('The Good, the Bad and the Ugly', '1966-01-01', 8.8, 8, 6),
('Forrest Gump', '1994-01-01', 8.8, 9, 1),
('The Lord of the Rings: The Two Towers', '2002-01-01', 8.8, 5, 4),
('Fight Club', '1999-01-01', 8.8, 10, 1),
('Inception', '2010-01-01', 8.8, 3, 8),
('Star Wars: Episode V - The Empire Strikes Back', '1980-01-01', 8.7, 11, 8),
('The Matrix', '1999-01-01', 8.7, 12, 8),
('Goodfellas', '1990-01-01', 8.7, 13, 2),
('Interstellar', '2014-01-01', 8.7, 3, 8),
('One Flew Over the Cuckoo''s Nest', '1975-01-01', 8.7, 13, 1),
('Se7en', '1995-01-01', 8.6, 10, 2),
('It''s a Wonderful Life', '1946-01-01', 8.6, 16, 1),
('The Silence of the Lambs', '1991-01-01', 8.6, 14, 9),
('Seven Samurai', '1954-01-01', 8.6, 15, 1),
('Saving Private Ryan', '1998-01-01', 8.6, 6, 10),
('The Green Mile', '1999-01-01', 8.6, 1, 1),
('City of God', '2002-01-01', 8.6, 24, 2),
('Life Is Beautiful', '1997-01-01', 8.6, 17, 1),
('Terminator 2: Judgment Day', '1991-01-01', 8.6, 18, 3),
('Star Wars', '1977-01-01', 8.6, 38, 8),
('Back to the Future', '1985-01-01', 8.5, 9, 8),
('Spirited Away', '2001-01-01', 8.6, 19, 14),
('The Pianist', '2002-01-01', 8.5, 21, 1),
('Parasite', '2019-01-01', 8.5, 20, 2),
('Dune: Part Two', '2024-01-01', 8.5, 3, 8),
('Psycho', '1960-01-01', 8.5, 36, 17),
('Gladiator', '2000-01-01', 8.5, 22, 3),
('Spider-Man: Across the Spider-Verse', '2023-01-01', 8.6, NULL, 14),
('The Lion King', '1994-01-01', 8.5, NULL, 14),
('The Departed', '2006-01-01', 8.5, 13, 2),
('Leon: The Professional', '1994-01-01', 8.5, 32, 3),
('American History X', '1998-01-01', 8.5, 31, 1),
('Whiplash', '2014-01-01', 8.5, 25, 18),
('The Prestige', '2006-01-01', 8.5, 3, 1),
('Grave of the Fireflies', '1988-01-01', 8.5, NULL, 14),
('Harakiri', '1962-01-01', 8.6, 15, 1),
('The Usual Suspects', '1995-01-01', 8.5, NULL, 2),
('Casablanca', '1942-01-01', 8.5, 43, 7),
('The Intouchables', '2011-01-01', 8.5, NULL, 1),
('Cinema Paradiso', '1988-01-01', 8.5, 46, 1),
('Modern Times', '1936-01-01', 8.5, 35, 15),
('Rear Window', '1954-01-01', 8.5, 36, 9),
('Django Unchained', '2012-01-01', 8.4, 7, 6),
('Once Upon a Time in the West', '1968-01-01', 8.5, 8, 6),
('City Lights', '1931-01-01', 8.5, 35, 15),
('Apocalypse Now', '1979-01-01', 8.4, 2, 10),
('Memento', '2000-01-01', 8.4, 3, 9),
('WALL-E', '2008-01-01', 8.4, 23, 14),
('12th Fail', '2023-01-01', 8.8, NULL, 1),
('Raiders of the Lost Ark', '1981-01-01', 8.4, 6, 4),
('Avengers: Infinity War', '2018-01-01', 8.4, NULL, 3),
('The Lives of Others', '2006-01-01', 8.4, NULL, 1),
('Sunset Boulevard', '1950-01-01', 8.4, 27, 20),
('Paths of Glory', '1957-01-01', 8.4, 28, 10),
('Spider-Man: Into the Spider-Verse', '2018-01-01', 8.4, NULL, 14),
('Witness for the Prosecution', '1957-01-01', 8.4, 43, 9),
('The Shining', '1980-01-01', 8.4, 28, 17),
('The Great Dictator', '1940-01-01', 8.4, 35, 15),
('Aliens', '1986-01-01', 8.4, 18, 3),
('Inglourious Basterds', '2009-01-01', 8.4, 7, 10),
('The Dark Knight Rises', '2012-01-01', 8.4, 3, 3),
('Coco', '2017-01-01', 8.4, NULL, 14),
('Dr. Strangelove', '1964-01-01', 8.4, 28, 15),
('Amadeus', '1984-01-01', 8.4, NULL, 18),
('Oldboy', '2003-01-01', 8.3, 33, 9),
('American Beauty', '1999-01-01', 8.3, NULL, 1),
('Toy Story', '1995-01-01', 8.3, 46, 14),
('Avengers: Endgame', '2019-01-01', 8.4, NULL, 3),
('Das Boot', '1981-01-01', 8.4, 37, 10),
('Braveheart', '1995-01-01', 8.3, 29, 10),
('Good Will Hunting', '1997-01-01', 8.3, 30, 1),
('Princess Mononoke', '1997-01-01', 8.3, 19, 14),
('Joker', '2019-01-01', 8.3, NULL, 1),
('Your Name', '2016-01-01', 8.4, 40, 14),
('High and Low', '1963-01-01', 8.4, 15, 2),
('3 Idiots', '2009-01-01', 8.4, 41, 15),
('Once Upon a Time in America', '1984-01-01', 8.3, 8, 2),
('Singin'' in the Rain', '1952-01-01', 8.3, NULL, 19),
('Capernaum', '2018-01-01', 8.4, NULL, 1),
('Come and See', '1985-01-01', 8.3, 44, 10),
('Requiem for a Dream', '2000-01-01', 8.3, 45, 1),
('Toy Story 3', '2010-01-01', 8.3, 39, 14),
('Return of the Jedi', '1983-01-01', 8.3, 38, 8),
('Eternal Sunshine of the Spotless Mind', '2004-01-01', 8.3, NULL, 7),
('The Hunt', '2012-01-01', 8.3, 26, 1),
('2001: A Space Odyssey', '1968-01-01', 8.3, 28, 8),
('Reservoir Dogs', '1992-01-01', 8.3, 7, 2),
('Ikiru', '1952-01-01', 8.3, 15, 1),
('Oppenheimer', '2023-01-01', 8.3, 3, 11),
('Lawrence of Arabia', '1962-01-01', 8.3, 34, 12),
('The Apartment', '1960-01-01', 8.3, 27, 15);

INSERT INTO movies_actors (movie_id, actor_id, role) VALUES
(1, 1, 'Andy Dufresne'),
(1, 2, 'Ellis Boyd Redding'),
(1, 3, 'Warden Norton'),
(2, 4, 'Don Vito Corleone'),
(2, 5, 'Michael Corleone'),
(2, 6, 'Sonny Corleone'),
(3, 7, 'Bruce Wayne'),
(3, 8, 'Joker'),
(3, 9, 'Harvey Dent'),
(4, 5, 'Michael Corleone'),
(5, 10, 'Juror 8'),
(5, 11, 'Juror 3'),
(5, 12, 'Juror 1'),
(6, 13, 'Frodo Baggins'),
(6, 14, 'Aragorn'),
(6, 15, 'Gandalf'),
(7, 16, 'Oskar Schindler'),
(7, 17, 'Itzhak Stern'),
(7, 18, 'Amon Goeth'),
(8, 19, 'Vincent Vega'),
(8, 20, 'Jules Winnfield'),
(11, 23, 'Forrest Gump'),
(13, 39, 'Tyler Durden'),
(13, 40, 'Narrator'),
(14, 22, 'Dom Cobb'),
(14, 27, 'Arthur'),
(15, 59, 'Luke Skywalker'),
(15, 60, 'Han Solo'),
(15, 61, 'Princess Leia'),
(16, 28, 'Neo'),
(16, 29, 'Morpheus'),
(16, 30, 'Trinity'),
(17, 32, 'Jimmy Conway'),
(17, 33, 'Tommy DeVito'),
(18, 34, 'Cooper'),
(18, 35, 'Brand'),
(18, 36, 'Murph'),
(22, 41, 'Clarice Starling'),
(22, 42, 'Hannibal Lecter'),
(28, 64, 'Terminator'),
(28, 65, 'Sarah Connor'),
(42, 51, 'Terence Fletcher'),
(42, 52, 'Andrew Neiman'),
(43, 53, 'Robert Angier'),
(43, 54, 'Olivia Wenscombe'),
(51, 22, 'Calvin Candie'),
(51, 23, 'Dr. King Schultz'),
(55, 22, 'Leonard Shelby'),
(56, 54, 'EVE'),
(56, 55, 'WALL-E'),
(69, 7, 'Bruce Wayne'),
(69, 8, 'Joker'),
(70, 67, 'Miguel'),
(77, 55, 'Joker'),
(78, 69, 'Taki Tachibana'),
(78, 70, 'Mitsuha Miyamizu'),
(80, 69, 'Rancho'),
(80, 70, 'Farhan'),
(80, 71, 'Raju'),
(96, 56, 'J. Robert Oppenheimer'),
(96, 57, 'Lewis Strauss');

/* ========== QUERIES ========== */

/* Mendapatkan Director, Berapa Genre yang di-Direct */
SELECT
    CONCAT(directors.first_name, ' ', directors.last_name) AS director_name,
    COUNT(movies.genre_id) AS total_genres
FROM directors
JOIN movies
    ON movies.director_id = directors.id
GROUP BY directors.first_name, directors.last_name;

/* Mendapatkan Actors yang Memiliki Roles Lebih dari 5 */
SELECT
    CONCAT(actors.first_name, ' ', actors.last_name) AS actor_name,
    COUNT(movies_actors.actor_id) AS total_roles
FROM actors
JOIN movies_actors
    ON actors.id = movies_actors.actor_id
GROUP BY actors.first_name, actors.last_name
HAVING COUNT(movies_actors.actor_id) > 5;

/* Mendapatkan Directors Paling Produktif Sepanjang Masa */
SELECT
    CONCAT(directors.first_name, ' ', directors.last_name) AS director_name,
    COUNT(movies.director_id) AS total_movies
FROM directors
JOIN movies
    ON movies.director_id = directors.id
GROUP BY directors.first_name, directors.last_name
ORDER BY total_movies DESC
LIMIT 1;

/* Mendapatkan Tahun Tersibuk Sepanjang Masa */
SELECT
    EXTRACT(YEAR FROM release_date) AS release_year,
    COUNT(*) AS total_movies
FROM movies
WHERE release_date IS NOT NULL
GROUP BY EXTRACT(YEAR FROM release_date)
ORDER BY total_movies DESC
LIMIT 1;

/* Mendapatkan Movies Berdasarkan Actor dalam 1 Record */
SELECT
    movies.title,
    STRING_AGG(
        CONCAT(actors.first_name, ' ', actors.last_name),
        ', '
    ) AS actors
FROM movies
JOIN movies_actors
    ON movies.id = movies_actors.movie_id
JOIN actors
    ON movies_actors.actor_id = actors.id
GROUP BY movies.title
ORDER BY movies.title;