// src/server.js
const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');

const authRoutes = require('./routes/auth');
const winRoutes = require('./routes/wins');
const analyticsRoutes = require('./routes/analytics');
const syncRoutes = require('./routes/sync');

dotenv.config();

const app = express();
app.use(cors());
app.use(express.json());

app.use('/auth', authRoutes);
app.use('/wins', winRoutes);
app.use('/analytics', analyticsRoutes);
app.use('/sync', syncRoutes);

app.listen(3000, () => {
  console.log('🚀 Server running on http://localhost:3000');
});