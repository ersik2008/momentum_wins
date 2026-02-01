// src/utils/insight.js
function buildInsight(streak, category) {
  if (streak === 0) return 'One win today is enough.';
  if (streak >= 5) return `Momentum is strong. ${category} is your strongest area.`;
  return `You’re building momentum. ${streak} days in a row.`;
}

module.exports = { buildInsight };