const db = require("../startup/database");

const query = (sql, params = []) =>
  new Promise((resolve, reject) => {
    db.query(sql, params, (err, results) => {
      if (err) return reject(err);
      resolve(results);
    });
  });

const transaction = async (work) => {
  const connection = await db.promise().getConnection();
  const run = async (sql, params = []) => (await connection.query(sql, params))[0];

  try {
    await connection.beginTransaction();
    const result = await work(run);
    await connection.commit();
    return result;
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
};

module.exports = { query, transaction };
