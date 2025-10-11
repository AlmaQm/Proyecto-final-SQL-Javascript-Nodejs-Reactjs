require('dotenv').config();
const express = require('express');
const cors = require('cors');
const app = express();
const port = process.env.PORT || 8000;

app.use(cors());
app.use(express.json());

const booksRouter = require('./routes/books');
const usersRouter = require('./routes/users');

app.use('/api/books', booksRouter);
app.use('/api/users', usersRouter);

app.get('/api/health', (req,res)=>res.json({ok:true, time: new Date()}));

app.listen(port, ()=> console.log(`API listening on ${port}`));
