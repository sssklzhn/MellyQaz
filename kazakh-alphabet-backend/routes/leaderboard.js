const express = require('express');
const router = express.Router();
const User = require('../models/User');
const UserProgress = require('../models/UserProgress');

// Получить рейтинг по опыту
router.get('/experience/:language', async (req, res) => {
  try {
    const { language } = req.params;
    const limit = parseInt(req.query.limit) || 20;
    const page = parseInt(req.query.page) || 1;
    const skip = (page - 1) * limit;
    
    // Находим пользователей с их прогрессом
    const users = await User.find({ language })
      .select('username profileProgress theme')
      .sort({ 'profileProgress.totalScore': -1 })
      .skip(skip)
      .limit(limit);
    
    const leaderboard = await Promise.all(users.map(async (user) => {
      const progress = await UserProgress.findOne({ userId: user._id })
        .select('totalExperience level statistics');
      
      return {
        rank: 0, // Заполним позже
        username: user.username,
        avatar: user.theme === 'boy' ? '👦' : user.theme === 'girl' ? '👧' : '👤',
        experience: progress?.totalExperience || 0,
        level: progress?.level || 1,
        testsTaken: progress?.statistics?.testsTaken || 0,
        gamesPlayed: progress?.statistics?.gamesPlayedCount || 0
      };
    }));
    
    // Сортируем по опыту и добавляем ранги
    leaderboard.sort((a, b) => b.experience - a.experience);
    leaderboard.forEach((user, index) => {
      user.rank = skip + index + 1;
    });
    
    // Общее количество пользователей
    const totalUsers = await User.countDocuments({ language });
    
    res.json({
      success: true,
      leaderboard,
      pagination: {
        page,
        limit,
        total: totalUsers,
        pages: Math.ceil(totalUsers / limit)
      }
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Получить рейтинг по дневной серии
router.get('/streak/:language', async (req, res) => {
  try {
    const { language } = req.params;
    
    const progresses = await UserProgress.find()
      .populate({
        path: 'userId',
        select: 'username theme',
        match: { language }
      })
      .select('userId dailyStreak totalExperience')
      .sort({ 'dailyStreak.current': -1 })
      .limit(10);
    
    const leaderboard = progresses
      .filter(p => p.userId) // Фильтруем по языку
      .map((progress, index) => ({
        rank: index + 1,
        username: progress.userId.username,
        avatar: progress.userId.theme === 'boy' ? '👦' : progress.userId.theme === 'girl' ? '👧' : '👤',
        streak: progress.dailyStreak.current,
        maxStreak: progress.dailyStreak.max,
        experience: progress.totalExperience
      }));
    
    res.json({
      success: true,
      leaderboard
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Получить позицию пользователя в рейтинге
router.get('/my-position/:userId', async (req, res) => {
  try {
    const { userId } = req.params;
    
    const user = await User.findById(userId);
    if (!user) {
      return res.status(404).json({ success: false, message: 'Пользователь не найден' });
    }
    
    // Общая позиция по опыту
    const allUsers = await User.find({ language: user.language })
      .sort({ 'profileProgress.totalScore': -1 });
    
    const userPosition = allUsers.findIndex(u => u._id.toString() === userId) + 1;
    
    // Ближайшие конкуренты
    const nearbyUsers = allUsers.slice(Math.max(0, userPosition - 3), Math.min(allUsers.length, userPosition + 2));
    
    const leaderboard = await Promise.all(nearbyUsers.map(async (u, index) => {
      const progress = await UserProgress.findOne({ userId: u._id })
        .select('totalExperience level');
      
      const globalIndex = allUsers.findIndex(user => user._id.toString() === u._id.toString());
      
      return {
        rank: globalIndex + 1,
        username: u.username,
        isMe: u._id.toString() === userId,
        avatar: u.theme === 'boy' ? '👦' : u.theme === 'girl' ? '👧' : '👤',
        experience: progress?.totalExperience || 0,
        level: progress?.level || 1
      };
    }));
    
    const myProgress = await UserProgress.findOne({ userId })
      .select('totalExperience level dailyStreak achievements');
    
    res.json({
      success: true,
      myPosition: userPosition,
      totalUsers: allUsers.length,
      myStats: {
        experience: myProgress?.totalExperience || 0,
        level: myProgress?.level || 1,
        currentStreak: myProgress?.dailyStreak?.current || 0,
        maxStreak: myProgress?.dailyStreak?.max || 0,
        achievements: myProgress?.achievements?.length || 0
      },
      nearby: leaderboard
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

module.exports = router;