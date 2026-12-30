const express = require("express");
require("dotenv").config({ quiet: true });
const cors = require("cors");
const helmet = require("helmet");

const db = require("./startup/database");
const { notFound, errorHandler } = require("./middlewares/errorMiddleware");

const app = express();
const port = process.env.PORT || 3200;

app.use(helmet());
app.use(cors());
app.use(express.json({ limit: "1mb" }));

app.get("/api/test", (req, res) => {
  res.json({ success: true, message: "CareerPath API is running" });
});

app.use(notFound);
app.use(errorHandler);

if (require.main === module) {
  db.query("SELECT 1", (err) => {
    if (err) return console.error("Database connection failed:", err.message);
    console.log("Connected to the database");
  });
  app.listen(port, '0.0.0.0', () => console.log(`Server running on http://localhost:${port}`));
}

module.exports = app;
