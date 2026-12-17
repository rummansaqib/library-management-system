# Library Management System

**Live demo:** https://rummansaqib.github.io/library-management-system/  
**Tech:** SQL · phpMyAdmin (MySQL) · SQLite

A relational database for a library: authors, books, members and loans, with a view that shows how many copies of each book are on the shelf.

## Features

- Normalised schema with keys and constraints
- `book_availability` view (copies minus books currently out)
- Queries for issued books, overdue loans, most borrowed titles and member history
- Live demo runs the real SQL in your browser and lets you issue and return books

## Run it

Import into MySQL with phpMyAdmin (Import → `sql/schema.sql`, then `sql/seed.sql`), or:

```bash
sqlite3 library.db < sql/schema.sql
sqlite3 library.db < sql/seed.sql
sqlite3 library.db < sql/queries.sql
```

## Files

- `sql/schema.sql` — tables and view
- `sql/seed.sql` — sample data
- `sql/queries.sql` — report queries
- `index.html` — browser SQL playground (sql.js / SQLite in WebAssembly)

---

Built by **Rumman Saqib** — AI / ML & automation engineer · [rummansaqib.com](https://rummansaqib.com) · [LinkedIn](https://www.linkedin.com/in/rumman-saqib)
