// const express = require('express');
// const router = express.Router();
// const Test = require('../models/Test');
// const UserProgress = require('../models/UserProgress');

// // Получить все тесты
// router.get('/:language', async (req, res) => {
//     try {
//         const { language } = req.params;
//         const tests = await Test.find({ language });
//         res.json(tests);
//     } catch (error) {
//         res.status(500).json({ message: 'Ошибка сервера' });
//     }
// });

// // Пройти тест
// router.post('/submit', async (req, res) => {
//     try {
//         const { userId, testId, answers } = req.body;
        
//         const test = await Test.findById(testId);
//         if (!test) {
//             return res.status(404).json({ message: 'Тест не найден' });
//         }
        
//         let score = 0;
//         let correctAnswers = 0;
        
//         test.questions.forEach((question, index) => {
//             if (answers[index] === question.correctAnswer) {
//                 score += question.points;
//                 correctAnswers++;
//             }
//         });
        
//         const progress = new UserProgress({
//             userId,
//             testId,
//             score,
//             totalQuestions: test.questions.length,
//             correctAnswers,
//             lastPlayed: new Date()
//         });
        
//         await progress.save();
        
//         res.json({
//             score,
//             totalQuestions: test.questions.length,
//             correctAnswers,
//             percentage: Math.round((correctAnswers / test.questions.length) * 100)
//         });
//     } catch (error) {
//         res.status(500).json({ message: 'Ошибка сервера' });
//     }
// });

// module.exports = router;
const express = require('express');
const router = express.Router();
const mongoose = require('mongoose');
const Test = require('../models/Test');
const UserProgress = require('../models/UserProgress');
const User = require('../models/User');

// Получить все тесты для языка
router.get('/:language', async (req, res) => {
  try {
    const { language } = req.params;
    const tests = await Test.find({ language, isActive: true })
      .select('title description category difficulty duration totalPoints')
      .sort('difficulty order');
    
    res.json({
      success: true,
      tests
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Получить конкретный тест
router.get('/test/:id', async (req, res) => {
  try {
    const test = await Test.findById(req.params.id);
    
    if (!test) {
      return res.status(404).json({ success: false, message: 'Тест не найден' });
    }
    
    // Не отправляем правильные ответы
    const testData = test.toObject();
    testData.questions.forEach(question => {
      question.options.forEach(option => delete option.isCorrect);
    });
    
    res.json({
      success: true,
      test: testData
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Отправить результаты теста
router.post('/submit/:testId', async (req, res) => {
  try {
    const { testId } = req.params;
    const { userId, answers, timeSpent } = req.body;
    
    const test = await Test.findById(testId);
    if (!test) {
      return res.status(404).json({ success: false, message: 'Тест не найден' });
    }
    
    // Проверка ответов
    let score = 0;
    let correctAnswers = 0;
    const results = [];
    
    test.questions.forEach((question, index) => {
      const userAnswer = answers[index];
      const isCorrect = userAnswer === question.correctAnswer;
      
      if (isCorrect) {
        score += question.points;
        correctAnswers++;
      }
      
      results.push({
        questionIndex: index,
        userAnswer,
        correctAnswer: question.correctAnswer,
        isCorrect,
        points: isCorrect ? question.points : 0,
        explanation: question.explanation
      });
    });
    
    const percentage = Math.round((score / test.totalPoints) * 100);
    const passed = percentage >= test.passingScore;
    
    // Обновляем прогресс пользователя
    const progress = await UserProgress.findOneAndUpdate(
      { userId },
      {
        $push: {
          testsCompleted: {
            testId,
            score,
            totalPoints: test.totalPoints,
            percentage,
            completedAt: new Date(),
            timeSpent
          }
        },
        $inc: {
          'statistics.testsTaken': 1,
          'statistics.totalStudyTime': Math.round(timeSpent / 60),
          totalExperience: score
        }
      },
      { new: true, upsert: true }
    );
    
    // Обновляем пользователя
    await User.findByIdAndUpdate(userId, {
      $inc: {
        'profileProgress.testsCompleted': 1,
        'profileProgress.totalScore': score
      }
    });
    
    // Проверяем достижения
    await checkAchievements(userId, progress);
    
    res.json({
      success: true,
      score,
      totalPoints: test.totalPoints,
      correctAnswers,
      totalQuestions: test.questions.length,
      percentage,
      passed,
      results,
      timeSpent,
      message: passed ? 'Поздравляем! Тест пройден!' : 'Попробуйте еще раз!'
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Получить статистику тестов пользователя
router.get('/stats/:userId', async (req, res) => {
  try {
    const progress = await UserProgress.findOne({ userId: req.params.userId })
      .populate('testsCompleted.testId', 'title category difficulty');
    
    if (!progress) {
      return res.json({
        success: true,
        stats: {
          totalTests: 0,
          averageScore: 0,
          bestScore: 0,
          totalTime: 0
        },
        recentTests: []
      });
    }
    
    const tests = progress.testsCompleted;
    const totalTests = tests.length;
    const averageScore = totalTests > 0 
      ? Math.round(tests.reduce((sum, t) => sum + t.percentage, 0) / totalTests)
      : 0;
    const bestScore = totalTests > 0 
      ? Math.max(...tests.map(t => t.percentage))
      : 0;
    const totalTime = tests.reduce((sum, t) => sum + (t.timeSpent || 0), 0);
    
    const recentTests = tests
      .sort((a, b) => new Date(b.completedAt) - new Date(a.completedAt))
      .slice(0, 5)
      .map(t => ({
        title: t.testId?.title || 'Тест',
        score: t.percentage,
        date: t.completedAt,
        timeSpent: t.timeSpent
      }));
    
    res.json({
      success: true,
      stats: {
        totalTests,
        averageScore,
        bestScore,
        totalTime: Math.round(totalTime / 60) // в минутах
      },
      recentTests
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Функция проверки достижений
async function checkAchievements(userId, progress) {
  const Achievement = require('../models/Achievement');
  
  const achievements = await Achievement.find();
  const userProgress = progress || await UserProgress.findOne({ userId });
  
  if (!userProgress) return;
  
  const unlocked = [];
  
  for (const achievement of achievements) {
    // Проверяем, не разблокировано ли уже достижение
    if (userProgress.achievements.some(a => a.achievementId === achievement.id)) {
      continue;
    }
    
    let conditionMet = false;
    
    switch (achievement.type) {
      case 'letter_master':
        conditionMet = userProgress.lettersLearned.length >= achievement.requirement;
        break;
      case 'test_expert':
        conditionMet = userProgress.testsCompleted.length >= achievement.requirement;
        break;
      case 'game_champion':
        conditionMet = userProgress.gamesPlayed.length >= achievement.requirement;
        break;
      case 'streak_king':
        conditionMet = userProgress.dailyStreak.current >= achievement.requirement;
        break;
      case 'speed_demon':
        // Среднее время прохождения теста менее requirement секунд
        const avgTime = userProgress.testsCompleted.length > 0
          ? userProgress.testsCompleted.reduce((sum, t) => sum + (t.timeSpent || 0), 0) / userProgress.testsCompleted.length
          : Infinity;
        conditionMet = avgTime <= achievement.requirement;
        break;
    }
    
    if (conditionMet) {
      userProgress.achievements.push({
        achievementId: achievement.id,
        unlockedAt: new Date()
      });
      userProgress.totalExperience += achievement.rewardPoints;
      unlocked.push(achievement);
    }
  }
  
  if (unlocked.length > 0) {
    await userProgress.save();
  }
  
  return unlocked;
}

module.exports = router;
