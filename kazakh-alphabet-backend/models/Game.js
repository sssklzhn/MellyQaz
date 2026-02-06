const mongoose = require('mongoose');

const GameSchema = new mongoose.Schema({
  title: {
    kazakh: { type: String, required: true },
    russian: { type: String, required: true }
  },
  description: {
    kazakh: String,
    russian: String
  },
  type: {
    type: String,
    enum: ['memory', 'quiz', 'matching', 'pronunciation'],
    required: true
  },
  language: { 
    type: String, 
    required: true,
    enum: ['kazakh', 'russian']
  },
  difficulty: {
    type: String,
    enum: ['easy', 'medium', 'hard'],
    default: 'easy'
  },
  data: mongoose.Schema.Types.Mixed,
  maxScore: { type: Number, default: 100 },
  timeLimit: Number,
  isActive: { type: Boolean, default: true },
  createdAt: { type: Date, default: Date.now }
});

const Game = mongoose.model('Game', GameSchema);

module.exports = Game;