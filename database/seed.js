if (process.argv[2] === "test") process.env.NODE_ENV = "test";

const fs = require("fs");
const path = require("path");
const mysql = require("mysql2/promise");
require("dotenv").config({ quiet: true });

const run = async () => {
  const database = process.env.NODE_ENV === "test" ? process.env.DB_NAME_TEST : process.env.DB_NAME;
  const connection = await mysql.createConnection({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database,
    charset: "utf8mb4",
    multipleStatements: true,
    ssl: false,
    allowPublicKeyRetrieval: true
  });

  const folder = path.join(__dirname, "seeds");
  for (const file of fs.readdirSync(folder).filter((name) => name.endsWith(".sql")).sort()) {
    await connection.query(fs.readFileSync(path.join(folder, file), "utf8"));
    console.log(`${database}: ${file} done`);
  }
  await connection.end();
};

run().catch((error) => {
  console.error("Seeding failed:", error.message);
  process.exit(1);
});
