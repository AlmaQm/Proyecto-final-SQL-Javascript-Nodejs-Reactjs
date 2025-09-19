-- 1. Crear esquema de staging y tablas espejo del CSV
DROP SCHEMA IF EXISTS STAGING CASCADE;
CREATE SCHEMA IF NOT EXISTS STAGING;

CREATE TABLE staging.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    year INT,
    publisher TEXT,
    image_s TEXT,
    image_m TEXT,
    image_l TEXT
);

CREATE TABLE staging.users (
    user_id INT,
    age INT,
    location TEXT
);

CREATE TABLE staging.ratings (
    user_id INT,
    isbn TEXT,
    rating INT,
    rated_at TIMESTAMP
);