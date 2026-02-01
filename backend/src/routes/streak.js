// src/utils/streak.js
function calculateStreak(dates) {
    const days = new Set(dates.map(d => d.toISOString().slice(0, 10)));
    let streak = 0;
    let current = new Date();

    while (true) {
        const key = current.toISOString().slice(0, 10);
        if (!days.has(key)) break;
        streak++;
        current.setDate(current.getDate() - 1);
    }

    return streak;
}

module.exports = { calculateStreak };