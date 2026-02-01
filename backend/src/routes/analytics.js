// src/routes/analytics.js
const { Router } = require('express');
const { prisma } = require('../prisma');
const { calculateStreak } = require('../utils/streak');
const { buildInsight } = require('../utils/insight');

const router = Router();

router.get('/overview', async (req, res) => {
  const { userId } = req.query;

  const wins = await prisma.win.findMany({
    where: { userId: userId, isDeleted: false },
    include: { category: true }
  });

  const streak = calculateStreak(wins.map(w => w.winDate));

  const categoryCount = {};
  wins.forEach(w => {
    categoryCount[w.category.title] = (categoryCount[w.category.title] || 0) + 1;
  });

  const strongestCategoryEntries = Object.entries(categoryCount)
    .sort((a, b) => b[1] - a[1]);
  const strongestCategory = strongestCategoryEntries[0] ? strongestCategoryEntries[0][0] : null;

  res.json({
    streak,
    totalWins: wins.length,
    strongestCategory,
    insight: buildInsight(streak, strongestCategory)
  });
});

module.exports = router;