--//ÍNDICES
-- Índice para buscar ratings por usuario
CREATE INDEX IF NOT EXISTS idx_ratings_user ON libros.ratings(user_id);

-- Índice para buscar ratings por libro
CREATE INDEX IF NOT EXISTS idx_ratings_book ON libros.ratings(isbn);

-- Índice para buscar libros por autor
CREATE INDEX IF NOT EXISTS idx_books_author ON libros.books(author);

-- Índice para buscar libros por título
CREATE INDEX IF NOT EXISTS idx_books_title ON libros.books(title);

--//VIEWS
-- Vista de ratings con info del usuario y del libro
CREATE OR REPLACE VIEW libros.ratings_full AS
SELECT 
    r.user_id, 
    u.age, 
    u.location, 
    r.isbn, 
    b.title, 
    b.author, 
    r.book_rating
FROM libros.ratings r
JOIN libros.users u ON r.user_id = u.user_id
JOIN libros.books b ON r.isbn = b.isbn;

-- Vista de libros con número de ratings y rating promedio
CREATE OR REPLACE VIEW libros.ratings_full AS
SELECT 
    r.user_id, 
    u.age, 
    u.location, 
    r.isbn, 
    b.title, 
    b.author, 
    r.book_rating
FROM libros.ratings r
JOIN libros.users u ON r.user_id = u.user_id
JOIN libros.books b ON r.isbn = b.isbn;

-- Vista de libros con número de ratings y rating promedio
CREATE OR REPLACE VIEW libros.books_summary AS
SELECT 
    b.isbn, 
    b.title, 
    b.author, 
    COUNT(r.book_rating) AS num_ratings, 
    AVG(r.book_rating) AS avg_rating
FROM libros.books b
LEFT JOIN libros.ratings r ON b.isbn = r.isbn
GROUP BY b.isbn, b.title, b.author;

-- Vista para análisis por usuario: cuántos ratings hace cada uno
CREATE OR REPLACE VIEW libros.users_summary AS
SELECT 
    u.user_id, 
    u.age, 
    u.location, 
    COUNT(r.book_rating) AS ratings_count, 
    AVG(r.book_rating) AS avg_user_rating
FROM libros.users u
LEFT JOIN libros.ratings r ON u.user_id = r.user_id
GROUP BY u.user_id, u.age, u.location;

-- Libros mejor valorados (promedio de rating)
SELECT 
    b.isbn,
    b.title,
    b.author,
    AVG(r.book_rating) AS avg_rating,
    COUNT(r.book_rating) AS num_ratings
FROM libros.books b
JOIN libros.ratings r ON b.isbn = r.isbn
GROUP BY b.isbn, b.title, b.author
ORDER BY avg_rating DESC
LIMIT 10;

--//ÍNDICES
-- Índice para buscar ratings por usuario
CREATE INDEX IF NOT EXISTS idx_ratings_user ON 
libros.ratings(user_id);

-- Índice para buscar ratings por libro
CREATE INDEX IF NOT EXISTS idx_ratings_book ON 
libros.ratings(isbn);

-- Índice para buscar libros por autor
CREATE INDEX IF NOT EXISTS idx_books_author ON 
libros.books(author);

-- Índice para buscar libros por título
CREATE INDEX IF NOT EXISTS idx_books_title ON 
libros.books(title);

--//VIEWS
-- Vista de ratings con info del usuario y del libro
CREATE OR REPLACE VIEW libros.ratings_full AS
SELECT 
    r.user_id, 
    u.age, 
    u.location, 
    r.isbn, 
    b.title, 
    b.author, 
    r.book_rating
FROM libros.ratings r
JOIN libros.users u ON r.user_id = u.user_id
JOIN libros.books b ON r.isbn = b.isbn;

-- Vista de libros con número de ratings y rating promedio
CREATE OR REPLACE VIEW libros.ratings_full AS
SELECT 
    r.user_id, 
    u.age, 
    u.location, 
    r.isbn, 
    b.title, 
    b.author, 
    r.book_rating
FROM libros.ratings r
JOIN libros.users u ON r.user_id = u.user_id
JOIN libros.books b ON r.isbn = b.isbn;

-- Vista de libros con número de ratings y rating promedio
CREATE OR REPLACE VIEW libros.books_summary AS
SELECT 
    b.isbn, 
    b.title, 
    b.author, 
    COUNT(r.book_rating) AS num_ratings, 
    AVG(r.book_rating) AS avg_rating
FROM libros.books b
LEFT JOIN libros.ratings r ON b.isbn = r.isbn
GROUP BY b.isbn, b.title, b.author;

-- Vista para análisis por usuario: cuántos ratings hace cada uno
CREATE OR REPLACE VIEW libros.users_summary AS
SELECT 
    u.user_id, 
    u.age, 
    u.location, 
    COUNT(r.book_rating) AS ratings_count, 
    AVG(r.book_rating) AS avg_user_rating
FROM libros.users u
LEFT JOIN libros.ratings r ON u.user_id = r.user_id
GROUP BY u.user_id, u.age, u.location;

-- Libros mejor valorados (promedio de rating)
SELECT 
    b.isbn,
    b.title,
    b.author,
    AVG(r.book_rating) AS avg_rating,
    COUNT(r.book_rating) AS num_ratings
FROM libros.books b
JOIN libros.ratings r ON b.isbn = r.isbn
GROUP BY b.isbn, b.title, b.author
ORDER BY avg_rating DESC
LIMIT 10;

SELECT COUNT(*) FROM staging.books;
SELECT COUNT(*) FROM staging.users;
SELECT COUNT(*) FROM staging.ratings;
