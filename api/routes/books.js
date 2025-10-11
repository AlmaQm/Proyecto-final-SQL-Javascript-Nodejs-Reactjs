const express = require('express');
const router = express.Router();
const ctrl = require('../controllers/books');

router.get('/', ctrl.list); // ?page=&limit=&author=&title=
router.get('/top', ctrl.top); // ?limit=
router.get('/:isbn', ctrl.get);
router.get('/prueba', ctrl.prueba);

module.exports = router;
