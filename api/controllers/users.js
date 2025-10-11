const service = require('../services/users');

exports.get = async (req,res) => {
  try {
    const id = req.params.id;
    const row = await service.get(id);
    if(!row) return res.status(404).json({error:'not found'});
    res.json(row);
  } catch(err){
    console.error(err);
    res.status(500).json({error:'server error'});
  }
};
