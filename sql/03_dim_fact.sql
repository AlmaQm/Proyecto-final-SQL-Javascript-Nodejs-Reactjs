-- 3. Esquema final con datos normalizados
CREATE SCHEMA IF NOT EXISTS libros;

CREATE TABLE libros.books (
    isbn TEXT PRIMARY KEY,
    book_title TEXT NOT NULL,
    book_author TEXT NOT NULL,
    year_of_publication INT,
    publisher TEXT,
    image_url_s TEXT,
    image_url_m TEXT,
    image_url_l TEXT
);

CREATE TABLE libros.users (
    user_id INT PRIMARY KEY,
    age INT,
    location TEXT
);

CREATE TABLE libros.ratings (
    rating_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES libros.users(user_id),
    isbn TEXT NOT NULL REFERENCES libros.books(isbn),
    book_rating INT CHECK (book_rating >= 0 AND book_rating <= 10),
    rated_at TIMESTAMP
);

-- 4. Insertar datos normalizados desde staging
INSERT INTO libros.books(isbn, book_title, book_author, year_of_publication, publisher, image_url_s, image_url_m, image_url_l)
SELECT isbn, title, author, year, publisher, image_s, image_m, image_l
FROM staging.books;

INSERT INTO libros.users(user_id, age, location)
SELECT DISTINCT user_id, age, location
FROM staging.users;

INSERT INTO libros.ratings(user_id, isbn, book_rating, rated_at)
SELECT s.user_id, s.isbn, s.rating, s.rated_at
FROM staging.ratings s
JOIN libros.users u ON s.user_id = u.user_id
JOIN libros.books b ON s.isbn = b.isbn;