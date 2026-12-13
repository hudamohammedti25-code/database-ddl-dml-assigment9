# Connecting into Databases: DDL and DML (MySQL + Node.js)

**Student:** Huda Mohammed Shueai Gamil Mohammed
**Student ID:** 20250040220
**Course:** Platform Based Programming (TI25I), Session 9

## Objective
Set up a MySQL database, connect to it from Node.js, and implement DDL and DML.

## Files
| File | Content |
|---|---|
| `sql/01_ddl.sql` | DDL: CREATE, ALTER, CREATE INDEX, RENAME, TRUNCATE, DROP |
| `sql/02_dml.sql` | DML: INSERT, SELECT (JOIN, aggregation), UPDATE, DELETE |
| `src/app.js` | Database connection, runs both files, parameterised query |
| `output.txt` | Output of a test run |

## Database design
- `students` (one) to `enrollments` (many)
- `courses` (one) to `enrollments` (many)

`enrollments` therefore implements a many-to-many relationship between students and courses.

## How to run
1. Install Node.js and XAMPP, then start **MySQL**.
2. `npm install`
3. `npm start`

Default connection: `localhost`, user `root`, empty password. Change it with the
`DB_HOST`, `DB_USER` and `DB_PASSWORD` environment variables.

**Note:** the script drops and recreates its own database, `pbp_session9_db`, on every run.

The SQL files can also be imported in phpMyAdmin (`01_ddl.sql` first).

## DDL and DML
- **DDL** defines or changes the *structure* (tables, columns, indexes).
- **DML** reads or changes the *data* stored in that structure. Some textbooks classify
  `SELECT` separately as DQL (Data Query Language).

Tested with Node.js 22 and MariaDB 10.11 (MySQL-compatible).
