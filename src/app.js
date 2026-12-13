// Connects Node.js to MySQL and runs the DDL and DML files
const fs = require('fs');
const path = require('path');
const mysql = require('mysql2/promise');

// Read a .sql file and split it into single statements
function readStatements(file) {
  return fs.readFileSync(path.join(__dirname, '..', 'sql', file), 'utf8')
    .split(/\r?\n/)
    .filter((line) => !line.trim().startsWith('--'))
    .join('\n')
    .split(';')
    .map((statement) => statement.trim())
    .filter(Boolean);
}

async function main() {
  // Default values match a standard XAMPP installation
  const db = await mysql.createConnection({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
  });
  console.log('Connected to the database server.');

  try {
    for (const file of ['01_ddl.sql', '02_dml.sql']) {
      console.log(`\n========== ${file} ==========`);
      for (const sql of readStatements(file)) {
        console.log(`\n> ${sql.replace(/\s+/g, ' ')}`);
        const [result] = await db.query(sql);
        if (Array.isArray(result)) console.table(result);
        else console.log(`OK (affected rows: ${result.affectedRows})`);
      }
    }

    // DML from code: placeholders (?) protect against SQL injection
    console.log('\n========== Parameterised query ==========');
    const [rows] = await db.execute(
      'SELECT student_no, name FROM students WHERE student_no = ?', ['20250040220']);
    console.table(rows);
  } finally {
    await db.end();
    console.log('Connection closed.');
  }
}

main().catch((error) => {
  console.error('Database error:', error.message);
  process.exitCode = 1;
});
