// models/TestResult.js
const mongoose = require('mongoose');

const TestResultSchema = new mongoose.Schema({
  userId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  testId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Test',
    required: true
  },
  answers: [{
    questionIndex: Number,
    userAnswer: Number,
    isCorrect: Boolean,
    timeSpent: Number
  }],
  score: {
    type: Number,
    required: true
  },
  totalPoints: {
    type: Number,
    required: true
  },
  percentage: {
    type: Number,
    required: true
  },
  timeSpent: {
    type: Number, // в секундах
    required: true
  },
  completedAt: {
    type: Date,
    default: Date.now
  }
}, {
  timestamps: true
});

// Индексы для быстрого поиска
TestResultSchema.index({ userId: 1, completedAt: -1 });
TestResultSchema.index({ testId: 1 });

const TestResult = mongoose.model('TestResult', TestResultSchema);

module.exports = TestResult;