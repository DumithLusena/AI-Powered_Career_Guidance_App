const mysql = require("mysql2");
require("dotenv").config({ quiet: true });

const isTest = process.env.NODE_ENV === "test";

const db = mysql.createPool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: isTest ? process.env.DB_NAME_TEST : process.env.DB_NAME,
  charset: "utf8mb4",
  waitForConnections: true,
  connectionLimit: 10,
  dateStrings: ["DATE"],
  allowPublicKeyRetrieval: true,
});

module.exports = db;
