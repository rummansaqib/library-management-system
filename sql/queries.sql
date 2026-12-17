-- name: Books available right now
SELECT title, author, copies, available
FROM book_availability
ORDER BY available DESC, title;

-- name: Books currently issued
SELECT l.loan_id, b.title, m.name AS member, l.issued_on, l.due_on
FROM loans l
JOIN books b ON b.book_id = l.book_id
JOIN members m ON m.member_id = l.member_id
WHERE l.returned_on IS NULL
ORDER BY l.due_on;

-- name: Overdue loans (as of 2026-12-17)
SELECT b.title, m.name AS member, l.due_on,
       CAST(julianday('2026-12-17') - julianday(l.due_on) AS INTEGER) AS days_late
FROM loans l
JOIN books b ON b.book_id = l.book_id
JOIN members m ON m.member_id = l.member_id
WHERE l.returned_on IS NULL AND l.due_on < '2026-12-17'
ORDER BY days_late DESC;

-- name: Most borrowed books
SELECT b.title, COUNT(*) AS times_borrowed
FROM loans l JOIN books b ON b.book_id = l.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC, b.title;

-- name: Books per category
SELECT category, COUNT(*) AS titles, SUM(copies) AS total_copies
FROM books
GROUP BY category
ORDER BY titles DESC;

-- name: Member borrowing history
SELECT m.name AS member, b.title, l.issued_on,
       COALESCE(l.returned_on, 'not returned') AS returned
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
ORDER BY m.name, l.issued_on;
