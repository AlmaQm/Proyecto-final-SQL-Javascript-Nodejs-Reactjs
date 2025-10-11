-- 3. Esquema final con datos normalizados
CREATE SCHEMA IF NOT EXISTS libros;
DROP TABLE IF EXISTS libros.books CASCADE;
DROP TABLE IF EXISTS libros.users CASCADE;
DROP TABLE IF EXISTS libros.ratings CASCADE;

CREATE TABLE libros.books (
    isbn TEXT PRIMARY KEY,
    title TEXT,
    author TEXT,
    year NUMERIC,
    publisher TEXT,
    image_s TEXT,
    image_m TEXT,
    image_l TEXT
);

CREATE TABLE libros.users (
    user_id TEXT PRIMARY KEY,
    age INT,
    location TEXT
);

CREATE TABLE libros.ratings (
    user_id TEXT NOT NULL REFERENCES libros.users(user_id),
    isbn TEXT NOT NULL REFERENCES libros.books(isbn),
    book_rating NUMERIC CHECK (book_rating >= 0 AND book_rating <= 10)
); --//PK compuesta para que que usuario y rating se unan

--//
INSERT INTO libros.books(
isbn,
title,
author,
year,
publisher,
image_s,
image_m,
image_l
)
SELECT
TRIM(isbn),
title,
author,
NULLIF (year,'')::NUMERIC,
publisher,
image_s,
image_m,
image_l
FROM staging.books
ON CONFLICT(isbn) DO NOTHING;

INSERT INTO libros.users (
user_id,
location,
age
)
SELECT
TRIM (user_id),
location,
age
FROM staging.users
ON CONFLICT(user_id) DO NOTHING;

INSERT INTO libros.ratings(user_id, isbn, book_rating)
SELECT 
TRIM (r.user_id), 
TRIM (r.isbn), 
r.book_rating
FROM staging.ratings r
JOIN libros.users u ON TRIM (r.user_id) = u.user_id
JOIN libros.books b ON TRIM (r.isbn) = b.isbn
WHERE TRIM(r.isbn) IS NOT NULL AND TRIM(r.user_id) IS NOT NULL;
