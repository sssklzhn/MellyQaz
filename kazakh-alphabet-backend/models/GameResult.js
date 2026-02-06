// models/GameResult.js
const mongoose = require('mongoose');

const GameResultSchema = new mongoose.Schema({
  userId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  gameId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Game',
    required: true
  },
  score: {
    type: Number,
    required: true
  },
  maxScore: {
    type: Number,
    required: true
  },
  percentage: {
    type: Number,
    required: true
  },
  timeSpent: {
    type: Number, // в секундах
    default: 0
  },
  gameType: {
    type: String,
    enum: ['memory', 'quiz', 'matching', 'pronunciation']
  },
  completedAt: {
    type: Date,
    default: Date.now
  }
}, {
  timestamps: true
});

// Индексы для быстрого поиска
GameResultSchema.index({ userId: 1, completedAt: -1 });
GameResultSchema.index({ gameId: 1 });

const GameResult = mongoose.model('GameResult', GameResultSchema);

module.exports = GameResult;