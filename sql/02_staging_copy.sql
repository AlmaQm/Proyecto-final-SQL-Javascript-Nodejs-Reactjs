-- 2. Cargar datos desde CSV
COPY staging.books(isbn, title, author, year, publisher, image_s, image_m, image_l)
FROM '/csv/books.csv' DELIMITER ',' CSV HEADER;

COPY staging.users(user_id, age, location)
FROM '/csv/users.csv' DELIMITER ',' CSV HEADER;

COPY staging.ratings(user_id, isbn, rating, rated_at)
FROM '/csv/ratings.csv' DELIMITER ',' CSV HEADER;