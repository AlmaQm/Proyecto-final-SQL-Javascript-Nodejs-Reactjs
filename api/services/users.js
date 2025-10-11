const db = require('../db');

exports.get = async (id) => {
  const user = await db.query('SELECT * FROM libros.users WHERE user_id=$1',[id]);
  if(user.rowCount===0) return null;
  const stats = await db.query('SELECT ratings_count, avg_user_rating FROM libros.users_summary WHERE user_id=$1',[id]);
  const ratings = await db.query('SELECT r.isbn, r.book_rating, b.title, b.author FROM libros.ratings r JOIN libros.books b ON r.isbn=b.isbn WHERE r.user_id=$1 ORDER BY rctid DESC LIMIT 10',[id]);
  return {user: user.rows[0], stats: stats.rows[0], recent: ratings.rows};
};
