SELECT
    b.book_id,
    a.surname,
    b.title,
    b.publication_year,
    b.pages,
    b.publisher
FROM books b
JOIN authors a ON b.author_id = a.author_id
ORDER BY b.book_id;
