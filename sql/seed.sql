-- Sample data
INSERT INTO authors (author_id, name, country) VALUES
 (1, 'Allama Muhammad Iqbal', 'Pakistan'),
 (2, 'Umera Ahmed', 'Pakistan'),
 (3, 'George Orwell', 'United Kingdom'),
 (4, 'Robert C. Martin', 'United States'),
 (5, 'Aurelien Geron', 'France'),
 (6, 'Mohsin Hamid', 'Pakistan');

INSERT INTO books (book_id, title, author_id, category, isbn, copies) VALUES
 (1, 'Bang-e-Dra', 1, 'Poetry', '978-969-0001', 3),
 (2, 'Peer-e-Kamil', 2, 'Novel', '978-969-0002', 2),
 (3, '1984', 3, 'Novel', '978-045-1524', 2),
 (4, 'Clean Code', 4, 'Programming', '978-013-2350', 2),
 (5, 'Hands-On Machine Learning', 5, 'AI', '978-109-8125', 1),
 (6, 'Animal Farm', 3, 'Novel', '978-045-2284', 1),
 (7, 'Exit West', 6, 'Novel', '978-073-5212', 1),
 (8, 'The Clean Coder', 4, 'Programming', '978-013-7081', 1);

INSERT INTO members (member_id, name, email, joined_on) VALUES
 (1, 'Ayesha Khan', 'ayesha@example.com', '2025-09-01'),
 (2, 'Hamza Ali', 'hamza@example.com', '2025-10-12'),
 (3, 'Fatima Noor', 'fatima@example.com', '2026-01-20'),
 (4, 'Bilal Ahmed', 'bilal@example.com', '2026-03-05');

INSERT INTO loans (loan_id, book_id, member_id, issued_on, due_on, returned_on) VALUES
 (1, 4, 1, '2026-10-01', '2026-10-15', '2026-10-14'),
 (2, 5, 2, '2026-11-20', '2026-12-04', NULL),
 (3, 3, 3, '2026-12-01', '2026-12-15', NULL),
 (4, 1, 1, '2026-12-05', '2026-12-19', NULL),
 (5, 2, 4, '2026-09-10', '2026-09-24', '2026-09-30'),
 (6, 4, 2, '2026-11-01', '2026-11-15', '2026-11-12'),
 (7, 7, 3, '2026-12-10', '2026-12-24', NULL);
