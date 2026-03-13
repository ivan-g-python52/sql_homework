CREATE TABLE movies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    genre VARCHAR(50),
    duration_min INTEGER CHECK (duration_min > 0),
    ticket_price NUMERIC(10, 2) DEFAULT 0.00,
    rating VARCHAR(10),
    is_3d BOOLEAN DEFAULT FALSE,
    release_date DATE
);

INSERT INTO movies (title, genre, duration_min, ticket_price, rating, is_3d, release_date) VALUES
    ('Интерстеллар', 'Фантастика', 169, 500.00, '12+', FALSE, '2014-11-06'),
    ('Начало', 'Фантастика', 148, 450.00, '16+', FALSE, '2010-07-22'),
    ('Тёмный рыцарь', 'Боевик', 152, 400.00, '16+', FALSE, '2008-07-18'),
    ('Король Лев', 'Мультфильм', 88, 350.00, '6+', TRUE, '2019-07-19'),
    ('Один дома', 'Комедия', 103, 300.00, '6+', FALSE, '1990-12-19'),
    ('Мстители: Финал', 'Фантастика', 181, 600.00, '16+', TRUE, '2019-04-29');

UPDATE movies
SET ticket_price = ticket_price + 50
WHERE genre = 'Фантастика';

DELETE FROM movies
WHERE id = 2;

UPDATE movies
SET rating = '16+'
WHERE title = 'Интерстеллар';

SELECT title, ticket_price
FROM movies
WHERE duration_min > 120;

SELECT *
FROM movies
ORDER BY ticket_price ASC;

SELECT COUNT(*) AS total_movies
FROM movies;

SELECT AVG(ticket_price) AS average_price
FROM movies;

SELECT genre, COUNT(*) AS movies_count
FROM movies
GROUP BY genre;

SELECT genre, AVG(ticket_price) AS avg_price
FROM movies
GROUP BY genre
HAVING AVG(ticket_price) > 350;