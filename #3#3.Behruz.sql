-- Лабораторная работа №3
-- Межтабличные связи
-- Вариант 1

-- 1. Проверка внешнего ключа
SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'books'::regclass;

-- 2. Проверка LEFT JOIN
SELECT
    a.author_id,
    a.surname,
    b.title
FROM authors a
LEFT JOIN books b
ON a.author_id = b.author_id;

-- 3. Временное удаление внешнего ключа
ALTER TABLE books
DROP CONSTRAINT books_author_id_fkey;

-- 4. Добавление тестовой книги без автора
INSERT INTO books
(author_id, title, publication_year, pages, publisher)
VALUES
(999, 'Тестовая книга', 2020, 100, 'Тестовое издательство');

-- 5. Проверка RIGHT JOIN
SELECT
    a.author_id,
    a.surname,
    b.book_id,
    b.title,
    b.author_id AS book_author_id
FROM authors a
RIGHT JOIN books b
ON a.author_id = b.author_id;

-- 6. Поиск книг без соответствующего автора
SELECT
    b.book_id,
    b.title,
    b.author_id
FROM books b
LEFT JOIN authors a
ON b.author_id = a.author_id
WHERE a.author_id IS NULL;

-- 7. Вывод всех авторов и всех книг
SELECT
    a.author_id,
    a.surname,
    b.book_id,
    b.title
FROM authors a
FULL OUTER JOIN books b
ON a.author_id = b.author_id;

-- 8. Удаление тестовой записи
DELETE FROM books
WHERE author_id = 999;

-- 9. Восстановление внешнего ключа
ALTER TABLE books
ADD CONSTRAINT books_author_id_fkey
FOREIGN KEY (author_id)
REFERENCES authors(author_id);

-- 10. Повторная проверка внешнего ключа
SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'books'::regclass
AND contype = 'f';
