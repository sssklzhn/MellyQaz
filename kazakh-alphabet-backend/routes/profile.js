const express = require('express');
const router = express.Router();
const User = require('../models/User');
const UserProgress = require('../models/UserProgress');

// Получить профиль пользователя
router.get('/:userId', async (req, res) => {
    try {
        const user = await User.findById(req.params.userId).select('-password');
        if (!user) {
            return res.status(404).json({ message: 'Пользователь не найден' });
        }
        
        const progress = await UserProgress.find({ userId: req.params.userId });
        
        res.json({
            user,
            progress
        });
    } catch (error) {
        res.status(500).json({ message: 'Ошибка сервера' });
    }
});

// Обновить профиль
router.put('/:userId', async (req, res) => {
    try {
        const { username, theme, language } = req.body;
        
        const user = await User.findById(req.params.userId);
        if (!user) {
            return res.status(404).json({ message: 'Пользователь не найден' });
        }
        
        if (username) user.username = username;
        if (theme) user.theme = theme;
        if (language) user.language = language;
        
        await user.save();
        
        res.json({
            id: user._id,
            username: user.username,
            email: user.email,
            theme: user.theme,
            language: user.language,
            profileProgress: user.profileProgress
        });
    } catch (error) {
        res.status(500).json({ message: 'Ошибка сервера' });
    }
});

// Рейтинг пользователей
router.get('/leaderboard/:language', async (req, res) => {
    try {
        const leaderboard = await User.aggregate([
            {
                $project: {
                    username: 1,
                    'profileProgress.totalScore': 1,
                    'profileProgress.testsCompleted': 1,
                    'profileProgress.alphabetLearned': 1,
                    score: { $add: ['$profileProgress.totalScore', { $multiply: ['$profileProgress.alphabetLearned', 10] }] }
                }
            },
            { $sort: { score: -1 } },
            { $limit: 20 }
        ]);
        
        res.json(leaderboard);
    } catch (error) {
        res.status(500).json({ message: 'Ошибка сервера' });
    }
});

module.exports = router;