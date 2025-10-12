--1. Libros publicados en un año concreto
SELECT isbn, title, author, year
FROM staging.books
WHERE year = '1999';

SELECT * FROM libros.books;

--2. Número de valoraciones por libro
SELECT b.isbn, b.title, COUNT(r.book_rating) AS num_ratings
FROM libros.books b
JOIN libros.ratings r ON b.isbn = r.isbn
GROUP BY b.isbn, b.title
ORDER BY num_ratings DESC;

--3 Media de valoración por autor 
--PERO muestra books que solo tienen 1 rating de 10:
SELECT 
    b.author,
    AVG(r.book_rating) AS avg_rating,
    COUNT(r.book_rating) AS num_ratings
FROM libros.books b
JOIN libros.ratings r ON b.isbn = r.isbn
GROUP BY b.author
ORDER BY avg_rating DESC;

--POR TANTO:
-- 3. Media de valoración por autor 
--Versión final que muestra ratings significativos:
SELECT 
    b.author,
    COUNT(r.book_rating) AS num_ratings, -- Contamos el número de ratings para cada autor
    ROUND(AVG(r.book_rating)::numeric, 2) AS avg_rating 
	-- Redondeamos el promedio a dos decimales y usamos ::numeric para asegurar el tipo de dato
FROM libros.books b
JOIN libros.ratings r ON b.isbn = r.isbn
WHERE b.author IS NOT NULL 
-- Filtro para asegurar que solo consideramos libros que tienen un autor definido
GROUP BY b.author
HAVING COUNT(r.book_rating) >= 100 
-- Importante: Filtra los autores que no alcanzan un mínimo de 100 ratings.
ORDER BY avg_rating DESC
LIMIT 10; -- Muestra solo los 10 autores principales

-- 4. Top de libros por media con un mínimo de votos
SELECT
    b.title,
    b.author,
    COUNT(r.book_rating) AS num_ratings,
    ROUND(AVG(r.book_rating)::numeric, 2) AS avg_rating
FROM libros.books b
JOIN libros.ratings r ON b.isbn = r.isbn
GROUP BY b.isbn, b.title, b.author
HAVING COUNT(r.book_rating) >= 5   
	--5 es la nota mínima del rating que te muestra
ORDER BY avg_rating DESC, num_ratings DESC
LIMIT 10;  
--muestra solo el top 10 ya que está ordenado por DESC

-- 5. Perfil básico de un usuario
SELECT 
    r.user_id,
    COUNT(r.book_rating) AS total_ratings,
    ROUND(AVG(r.book_rating)::numeric, 2) AS avg_rating
FROM libros.ratings r
WHERE TRIM(r.user_id) = '67'
GROUP BY r.user_id;

SELECT '"' || user_id || '"' AS user_id_raw, LENGTH(user_id) AS len
FROM libros.users
WHERE user_id LIKE '%55%';

-- 6. Autores favoritos de un usuario
SELECT 
    b.author,
    COUNT(r.book_rating) AS num_ratings,
    ROUND(AVG(r.book_rating)::numeric, 2) AS avg_rating
FROM libros.ratings r
JOIN libros.books b ON r.isbn = b.isbn
WHERE TRIM(r.user_id) = '67'
GROUP BY b.author
HAVING COUNT(r.book_rating) > 0
ORDER BY avg_rating DESC, num_ratings DESC;

-- 7. Recomendación simple de libros similares
WITH params AS (
    SELECT '0385504209' AS base_isbn -- Cambia este valor por el ISBN de tu libro de referencia
)
-- 2. CTE para obtener los datos del libro base (Autor y Año)
, base_book AS (
    SELECT 
        b.author, 
        b.year
    FROM libros.books b
    JOIN params p ON b.isbn = p.base_isbn
    -- Aseguramos que el año sea un valor numérico válido para la comparación
    WHERE b.year IS NOT NULL AND b.author IS NOT NULL
)
--
-- 7. Recomendación simple de libros similares
-- Dado un libro concreto (ISBN de referencia), devuelve otros libros del mismo autor 
-- publicados en un rango de ±2 años respecto al año de publicación del libro seleccionado.

-- 1. Definimos la variable del libro base (puedes cambiar este ISBN de prueba)
WITH params AS (
    SELECT '0385504209' AS base_isbn -- Cambia este valor por el ISBN de tu libro de referencia
)
-- 2. CTE para obtener los datos del libro base (Autor y Año)
, base_book AS (
    SELECT 
        b.author, 
        b.year
    FROM libros.books b
    JOIN params p ON b.isbn = p.base_isbn
    -- Aseguramos que el año sea un valor numérico válido para la comparación
    WHERE b.year IS NOT NULL AND b.author IS NOT NULL
)
-- 3. Consulta principal para encontrar los libros similares
-- 7. Recomendación simple de libros similares
-- Dado un libro concreto (ISBN de referencia), devuelve otros libros del mismo autor 
-- publicados en un rango de ±2 años respecto al año de publicación del libro seleccionado.

-- 1. Definimos la variable del libro base (puedes cambiar este ISBN de prueba)
WITH params AS (
    SELECT '0385504209' AS base_isbn -- Cambia este valor por el ISBN de tu libro de referencia
)
-- 2. CTE para obtener los datos del libro base (Autor y Año)
, base_book AS (
    SELECT 
        b.author, 
        b.year
    FROM libros.books b
    JOIN params p ON b.isbn = p.base_isbn
    -- Aseguramos que el año sea un valor numérico válido para la comparación
    WHERE b.year IS NOT NULL AND b.author IS NOT NULL
)

-- 7. Recomendación simple de libros similares
SELECT 
    b_sim.isbn,
    b_sim.title,
    b_sim.author,
    b_sim.year
FROM 
    libros.books b_base -- el libro base de referencia
JOIN 
    libros.books b_sim -- los libros similares que buscamos
    -- Condición 1: El libro similar debe tener el mismo autor que el libro base
    ON b_sim.author = b_base.author 
WHERE 
    -- Filtro 1: Especificamos cuál es el libro base (solo se necesita un registro)
    b_base.isbn = '0385504209' 
    
    -- Condición 2: El año de publicación debe estar en el rango (Año_Base - 2, Año_Base + 2)
    AND b_sim.year BETWEEN (b_base.year - 2) AND (b_base.year + 2)
    
    -- Condición 3: Excluimos el libro base de la lista de recomendaciones
    AND b_sim.isbn <> b_base.isbn 
    
    -- Excluimos registros con valores NULL que podrían causar problemas
    AND b_sim.year IS NOT NULL 
    AND b_sim.author IS NOT NULL

ORDER BY b_sim.year DESC, b_sim.title ASC;

-- 8. Distribución de ratings de un libro
-- Muestra la cuenta de cuántas veces se ha dado cada valor de rating (0–10) a un libro específico
SELECT 
    r.book_rating,  -- La columna que queremos contar (el valor del rating, de 0 a 10)
    COUNT(r.book_rating) AS rating_count -- Cuenta cuántas veces aparece ese valor
FROM 
    libros.ratings r
WHERE 
    -- Filtramos por el ISBN del libro que queremos analizar
    r.isbn = '0385504209' -- ISBN: El Código Da Vinci
GROUP BY 
    r.book_rating 
	-- Agrupamos los resultados por el valor de rating (0, 1, 2, ..., 10)
ORDER BY 
    r.book_rating DESC; 
	-- Ordenamos para ver primero los ratings más altos

--//9. Tendencia temporal de ratings de un libro
ALTER TABLE libros.ratings
ADD COLUMN IF NOT EXISTS rating_date DATE;

UPDATE libros.ratings
SET rating_date = 
    -- Simula una fecha aleatoria entre 2020-01-01 y la fecha actual (por ejemplo, 2024-12-31)
    (DATE '2020-01-01' + FLOOR(RANDOM() * (DATE '2024-12-31' - DATE '2020-01-01')) * '1 day'::interval);

SELECT 
    -- primer día del mes para la etiqueta
    rating_month,
    -- Promedio del mes
    current_avg_rating,

    ROUND(
        AVG(current_avg_rating) 
        OVER (
            ORDER BY rating_month 
            ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING -- Ventana de 3 meses (Mes Anterior, Mes Actual, Mes Siguiente)
        )::NUMERIC, 
    2) AS moving_avg_3_month
FROM (
    -- Subconsulta para obtener el rating promedio mensual de un ISBN concreto
    SELECT
        DATE_TRUNC('month', r.rating_date)::DATE AS rating_month,
        ROUND(AVG(r.book_rating)::NUMERIC, 2) AS current_avg_rating
    FROM libros.ratings r
    WHERE r.isbn = '0385504209'
    GROUP BY 1
) AS monthly_avg
WHERE current_avg_rating IS NOT NULL
ORDER BY rating_month;

-- 10. Top libros como JSON
WITH top_books_data AS (
    SELECT
        b.isbn,
        b.title,
        b.author,
        -- Calculamos el promedio de rating, redondeado a 2 decimales
        ROUND(AVG(r.book_rating)::NUMERIC, 2) AS avg_rating,
        -- Contamos el número total de ratings
        COUNT(r.book_rating) AS num_ratings
    FROM 
        libros.books b
    JOIN 
        libros.ratings r ON b.isbn = r.isbn
    GROUP BY 
        b.isbn, b.title, b.author -- Agrupamos
    HAVING 
        COUNT(r.book_rating) >= 10 
    ORDER BY 
        avg_rating DESC, num_ratings DESC -- Ordenamos por rating
    LIMIT 10
)
-- Todas las filas resultantes en un único array JSON
SELECT
    json_agg(
        -- Construye un objeto JSON para cada libro
        json_build_object(
            'isbn', t.isbn,
            'titulo', t.title,
            'autor', t.author,
            'media_rating', t.avg_rating,
            'votos_totales', t.num_ratings
        )
    ) AS top_n_libros_json
FROM 
    top_books_data t;
