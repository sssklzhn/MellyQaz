// const mongoose = require('mongoose');

// const UserProgressSchema = new mongoose.Schema({
//     userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
//     testId: { type: mongoose.Schema.Types.ObjectId, ref: 'Test' },
//     score: { type: Number, default: 0 },
//     totalQuestions: { type: Number, default: 0 },
//     correctAnswers: { type: Number, default: 0 },
//     lettersLearned: [{ type: String }],
//     completedTests: [{ type: mongoose.Schema.Types.ObjectId, ref: 'Test' }],
//     lastPlayed: { type: Date, default: Date.now }
// });

// module.exports = mongoose.model('UserProgress', UserProgressSchema);

const mongoose = require('mongoose');

const UserProgressSchema = new mongoose.Schema({
  userId: { 
    type: mongoose.Schema.Types.ObjectId, 
    ref: 'User', 
    required: true 
  },
  lettersLearned: [{
    letterId: { type: mongoose.Schema.Types.ObjectId, ref: 'Alphabet' },
    letter: String,
    language: String,
    learnedAt: { type: Date, default: Date.now },
    score: { type: Number, default: 0 }
  }],
  testsCompleted: [{
    testId: { type: mongoose.Schema.Types.ObjectId, ref: 'Test' },
    score: Number,
    totalPoints: Number,
    percentage: Number,
    completedAt: { type: Date, default: Date.now },
    timeSpent: Number // в секундах
  }],
  gamesPlayed: [{
    gameId: { type: mongoose.Schema.Types.ObjectId, ref: 'Game' },
    score: Number,
    maxScore: Number,
    playedAt: { type: Date, default: Date.now }
  }],
  dailyStreak: {
    current: { type: Number, default: 0 },
    max: { type: Number, default: 0 },
    lastActivity: Date
  },
  totalExperience: { type: Number, default: 0 },
  level: { type: Number, default: 1 },
  achievements: [{
    achievementId: String,
    unlockedAt: Date
  }],
  statistics: {
    totalStudyTime: { type: Number, default: 0 }, // в минутах
    averageScore: { type: Number, default: 0 },
    testsTaken: { type: Number, default: 0 },
    gamesPlayedCount: { type: Number, default: 0 }
  },
  updatedAt: { type: Date, default: Date.now }
});

UserProgressSchema.pre('save', function(next) {
  this.updatedAt = Date.now();
  
  // Автоматически обновляем уровень на основе опыта
  if (this.totalExperience >= 1000) this.level = 10;
  else if (this.totalExperience >= 800) this.level = 9;
  else if (this.totalExperience >= 600) this.level = 8;
  else if (this.totalExperience >= 400) this.level = 7;
  else if (this.totalExperience >= 300) this.level = 6;
  else if (this.totalExperience >= 200) this.level = 5;
  else if (this.totalExperience >= 150) this.level = 4;
  else if (this.totalExperience >= 100) this.level = 3;
  else if (this.totalExperience >= 50) this.level = 2;
  
  next();
});

const UserProgress = mongoose.model('UserProgress', UserProgressSchema);

module.exports = UserProgress;