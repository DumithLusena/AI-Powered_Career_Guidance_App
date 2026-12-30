const AppError = require("../utils/app-error");

const notFound = (req, res) => {
  res.status(404).json({ success: false, message: "Route not found." });
};

const errorHandler = (err, req, res, next) => {
  if (err.isJoi) {
    return res.status(400).json({ success: false, message: err.details[0].message });
  }

  if (err instanceof AppError || (err.status >= 400 && err.status < 500)) {
    return res.status(err.status).json({ success: false, message: err.message });
  }

  console.error(`${req.method} ${req.path} failed:`, err.message);
  res.status(500).json({ success: false, message: "Something went wrong. Please try again." });
};

module.exports = { notFound, errorHandler };
