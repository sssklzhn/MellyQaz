const mongoose = require('mongoose');

const AchievementSchema = new mongoose.Schema({
  id: { type: String, required: true, unique: true },
  title: {
    kazakh: { type: String, required: true },
    russian: { type: String, required: true }
  },
  description: {
    kazakh: String,
    russian: String
  },
  icon: { type: String, required: true },
  type: {
    type: String,
    enum: ['letter_master', 'test_expert', 'game_champion', 'streak_king', 'speed_demon'],
    required: true
  },
  requirement: { type: Number, required: true },
  rewardPoints: { type: Number, default: 50 },
  rarity: {
    type: String,
    enum: ['common', 'rare', 'epic', 'legendary'],
    default: 'common'
  }
});

const Achievement = mongoose.model('Achievement', AchievementSchema);

module.exports = Achievement;