// src/routes/auth.js
const { Router } = require('express');
const { prisma } = require('../prisma');

const router = Router();

router.post('/anon', async (req, res) => {
  const { timezone } = req.body;

  const user = await prisma.user.create({
    data: { timezone: timezone || 'UTC' }
  });

  res.json({ userId: user.id });
});

module.exports = router;