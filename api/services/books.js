const db = require('../db');

// exports.list = async ({page=1, limit=20, author, title}) => {
//   title = "Classical Mythology";
//   const offset = (page-1)*limit;
//   let where = [];
//   let params = [];
//   if(author){ params.push('%'+author+'%'); where.push(`author ILIKE $${params.length}`); }
//   if(title){ params.push('%'+title+'%'); where.push(`title ILIKE $${params.length}`); }
//   const whereSQL = where.length ? 'WHERE ' + where.join(' AND ') : '';
//   const q = `SELECT isbn, title, author, year, publisher FROM libros.books ${whereSQL} ORDER BY title LIMIT $${params.length+1} OFFSET $${params.length+2}`;
//   params.push(limit, offset);
//   const res = await db.query(q, params);
//   return res.rows;
// };

exports.list = async ({ page = 1, limit = 20, title, author } = {}) => {
  const offset = (page - 1) * limit;
  const where = [];
  const params = [];

  if (title) {
    params.push(`%${title}%`);
    where.push(`title ILIKE $${params.length}`);
  }


  if (author) {
    params.push(`%${author}%`);
    where.push(`author ILIKE $${params.length}`);
  }

  const whereSQL = where.length ? 'WHERE ' + where.join(' AND ') : '';
  const q = `
    SELECT isbn, title, author, year, publisher
    FROM libros.books
    ${whereSQL}
    ORDER BY title
    LIMIT $${params.length + 1}
    OFFSET $${params.length + 2}`
  ;

  params.push(limit, offset);

  const res = await db.query(q, params);
  return res.rows;
};

exports.top = async (limit=10) => {
  const q = `
    SELECT b.isbn, b.title, b.author, COUNT(r.book_rating) AS num_ratings, AVG(r.book_rating)::numeric(10,2) AS avg_rating
    FROM libros.books b
    JOIN libros.ratings r ON b.isbn = r.isbn
    GROUP BY b.isbn,b.title,b.author
    ORDER BY avg_rating DESC
    LIMIT $1`;
  const res = await db.query(q, [limit]);
  return res.rows;
};

exports.get = async (isbn) => {
  const book = await db.query('SELECT * FROM libros.books WHERE isbn=$1', [isbn]);
  if(book.rowCount===0) return null;
  const stats = await db.query('SELECT COUNT(book_rating) AS num_ratings, AVG(book_rating)::numeric(10,2) AS avg_rating FROM libros.ratings WHERE isbn=$1', [isbn]);
  const ratings = await db.query('SELECT r.user_id, r.book_rating, u.age, u.location FROM libros.ratings r JOIN libros.users u ON r.user_id=u.user_id WHERE r.isbn=$1 ORDER BY rctid DESC LIMIT 20', [isbn]);
  return {book: book.rows[0], stats: stats.rows[0], ratings: ratings.rows};
};

exports.prueba = async () => {
  const querry = `
  SELECT *
  FROM books
  LIMIT 10
  `;
  const res = await db.query(querry);
  return res.rows;
};