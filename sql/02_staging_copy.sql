-- 2. Cargar datos desde CSV
COPY staging.books
FROM '/backups/books.csv' 
DELIMITER ';' 
CSV HEADER
QUOTE '"'
ESCAPE '\';

COPY staging.users
FROM '/backups/users.csv' 
DELIMITER ';'
CSV HEADER
QUOTE '"'
ESCAPE '\'
NULL 'NULL';

COPY staging.ratings
FROM '/backups/ratings.csv' 
DELIMITER ';' 
CSV HEADER
QUOTE '"'
ESCAPE '\';
