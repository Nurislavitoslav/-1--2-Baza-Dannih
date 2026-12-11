-- ==========================================
-- ЛАБОРАТОРНАЯ РАБОТА №2
-- Вариант 1
-- ==========================================

-- Запрос 1. Выбор книг 90-х годов,
-- в которых больше 200 страниц

SELECT *
FROM books
WHERE publication_year BETWEEN 1990 AND 1999
AND pages > 200;


-- Запрос 2. Поиск отечественных авторов,
-- фамилии которых начинаются на букву В

SELECT *
FROM authors
WHERE nationality = 'Русский'
AND surname LIKE 'В%';


-- Запрос 3. Создание таблицы с книгами 90-х годов
-- и информацией об авторах

CREATE TABLE books_90s AS
SELECT
    b.book_id,
    b.author_id,
    a.surname,
    a.first_name,
    b.title,
    b.publication_year,
    b.pages,
    b.publisher
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE b.publication_year BETWEEN 1990 AND 1999
AND b.pages > 200;


-- Запрос 4. Добавление книг 80-х годов
-- в таблицу books_90s

INSERT INTO books_90s
SELECT
    b.book_id,
    b.author_id,
    a.surname,
    a.first_name,
    b.title,
    b.publication_year,
    b.pages,
    b.publisher
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE b.publication_year BETWEEN 1980 AND 1989;


-- Запрос 5. Изменение года публикации
-- с 1995 на 1996

UPDATE books_90s
SET publication_year = 1996
WHERE publication_year = 1995;


-- Запрос 6. Удаление книг авторов,
-- фамилии которых начинаются на букву А

DELETE FROM books_90s
WHERE surname LIKE 'А%';


-- Запрос 7. Подсчёт количества книг каждого автора

SELECT
    a.author_id,
    a.surname,
    a.first_name,
    COUNT(b.book_id) AS books_count
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.surname, a.first_name
ORDER BY a.surname;
