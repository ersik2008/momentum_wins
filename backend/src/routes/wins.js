// src/routes/wins.js
const { Router } = require('express');
const { prisma } = require('../prisma');

const router = Router();

router.post('/', async (req, res) => {
  const { userId, categoryId, text, winDate } = req.body;

  if (!text || text.length > 100) {
    return res.status(400).json({ error: 'Invalid text' });
  }

  const win = await prisma.win.create({
    data: {
      userId,
      categoryId,
      text,
      winDate: new Date(winDate),
      isSynced: true
    }
  });

  res.json(win);
});

router.get('/', async (req, res) => {
  const { userId } = req.query;

  const wins = await prisma.win.findMany({
    where: { userId: userId, isDeleted: false },
    orderBy: { winDate: 'desc' }
  });

  res.json(wins);
});

module.exports = router;