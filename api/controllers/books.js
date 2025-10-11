const service = require('../services/books');

exports.list = async (req,res) => {
  const { page=1, limit=20, title, author } = req.query;
  try {
    const data = await service.list({page: Number(page), limit: Number(limit), title, author});
    res.json(data);
  } catch (err){
    console.error(err);
    res.status(500).json({error: 'server error'});
  }
};

exports.top = async (req,res) => {
  try {
    const limit = Number(req.query.limit) || 10;
    const rows = await service.top(limit);
    res.json(rows);
  } catch (err){
    console.error(err);
    res.status(500).json({error:'server error'});
  }
};

exports.get = async (req,res) => {
  try {
    const isbn = req.params.isbn;
    const row = await service.get(isbn);
    if(!row) return res.status(404).json({error:'not found'});
    res.json(row);
  } catch(err){
    console.error(err);
    res.status(500).json({error:'server error'});
  }
};

exports.prueba = async (req,res) => {
  try {
    const data = await service.prueba();
    res.json(data);
  } catch (err){
    console.error(err);
    res.status(500).json({error: 'server error'});
  }
};