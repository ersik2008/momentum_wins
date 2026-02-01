// src/routes/sync.js
const { Router } = require('express');
const { prisma } = require('../prisma');

const router = Router();

router.post('/', async (req, res) => {
  const { userId, wins } = req.body;

  for (const win of wins) {
    await prisma.win.upsert({
      where: { id: win.id },
      update: {
        text: win.text,
        categoryId: win.categoryId,
        winDate: new Date(win.winDate),
        isDeleted: win.isDeleted,
        isSynced: true
      },
      create: {
        id: win.id,
        userId,
        categoryId: win.categoryId,
        text: win.text,
        winDate: new Date(win.winDate),
        isSynced: true
      }
    });
  }

  res.json({ status: 'synced' });
});

module.exports = router;