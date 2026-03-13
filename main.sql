CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_first_name VARCHAR(100),
    author_last_name VARCHAR(100),
    publication_year INTEGER,
    isbn CHAR(13) UNIQUE,
    pages INTEGER CHECK (pages > 0),
    is_borrowed BOOLEAN DEFAULT FALSE
);

INSERT INTO books (title, author_first_name, author_last_name, publication_year, isbn, pages) VALUES
    ('Чистый код: создание, анализ и рефакторинг', 'Роберт', 'Мартин', 2008, '9780132350884', 464),
    ('Программирование на Python', 'Марк', 'Лутц', 2013, '9781449355739', 1648),
    ('Изучаем SQL', 'Алан', 'Бьюли', 2020, '9781492077220', 750),
    ('Война и мир', 'Лев', 'Толстой', 1869, '9781234567897', 1225),
    ('Преступление и наказание', 'Фёдор', 'Достоевский', 1866, '9789876543210', 671),
    ('Грокаем алгоритмы', 'Адитья', 'Бхаргава', 2016, '9781617292231', 288),
    ('Современный Java: рецепты программирования', 'Кен', 'Кузен', 2018, '9781492062387', 576),
    ('Программирование: введение в профессию', 'Андрей', 'Столяров', 2019, '9785998001237', 1104);


SELECT 
    CONCAT(author_first_name, ' ', author_last_name) AS full_author_name,
    title,
    publication_year
FROM books;

SELECT *
FROM books
ORDER BY publication_year DESC
OFFSET 3 ROWS
FETCH NEXT 3 ROWS ONLY;   

WITH author_totals AS (
    SELECT 
        author_first_name,
        author_last_name,
        SUM(pages) AS total_pages
    FROM books
    GROUP BY author_first_name, author_last_name
    HAVING SUM(pages) > 1000
)
SELECT 
    CONCAT(b.author_first_name, ' ', b.author_last_name) AS author,
    MAX(b.pages) AS max_pages
FROM books b
JOIN author_totals at ON b.author_first_name = at.author_first_name 
                     AND b.author_last_name = at.author_last_name
GROUP BY b.author_first_name, b.author_last_name;

UPDATE books
SET is_borrowed = TRUE
WHERE title LIKE '%Чистый код%';  

SELECT *
FROM books
WHERE title ILIKE '%Программирование%'   
  AND publication_year > 2015;