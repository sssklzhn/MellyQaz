const express = require('express');
const router = express.Router();
const mongoose = require('mongoose');
const Game = require('../models/Game');
const UserProgress = require('../models/UserProgress');
const User = require('../models/User');

// Получить все игры для языка
router.get('/:language', async (req, res) => {
  try {
    const { language } = req.params;
    const games = await Game.find({ language, isActive: true })
      .select('title description type difficulty maxScore timeLimit')
      .sort('difficulty');
    
    res.json({
      success: true,
      games
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Получить конкретную игру
router.get('/game/:id', async (req, res) => {
  try {
    const game = await Game.findById(req.params.id);
    
    if (!game) {
      return res.status(404).json({ success: false, message: 'Игра не найдена' });
    }
    
    // Генерируем данные для игры в зависимости от типа
    let gameData = game.toObject();
    
    switch (game.type) {
      case 'memory':
        // Игра на память с буквами
        gameData.data = generateMemoryGameData(game.language);
        break;
      case 'matching':
        // Игра на сопоставление
        gameData.data = generateMatchingGameData(game.language);
        break;
      case 'quiz':
        // Викторина
        gameData.data = generateQuizGameData(game.language);
        break;
      default:
        gameData.data = game.data;
    }
    
    res.json({
      success: true,
      game: gameData
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Отправить результаты игры
router.post('/submit/:gameId', async (req, res) => {
  try {
    const { gameId } = req.params;
    const { userId, score, timeSpent } = req.body;
    
    const game = await Game.findById(gameId);
    if (!game) {
      return res.status(404).json({ success: false, message: 'Игра не найдена' });
    }
    
    const percentage = Math.round((score / game.maxScore) * 100);
    
    // Обновляем прогресс пользователя
    const progress = await UserProgress.findOneAndUpdate(
      { userId },
      {
        $push: {
          gamesPlayed: {
            gameId,
            score,
            maxScore: game.maxScore,
            playedAt: new Date()
          }
        },
        $inc: {
          'statistics.gamesPlayedCount': 1,
          totalExperience: Math.round(score / 2)
        }
      },
      { new: true, upsert: true }
    );
    
    // Обновляем пользователя
    await User.findByIdAndUpdate(userId, {
      $inc: {
        'profileProgress.gamesPlayed': 1,
        'profileProgress.totalScore': Math.round(score / 2)
      }
    });
    
    // Проверяем достижения
    const Achievement = require('../models/Achievement');
    const achievements = await Achievement.find({ type: 'game_champion' });
    
    for (const achievement of achievements) {
      if (progress.gamesPlayed.length >= achievement.requirement) {
        if (!progress.achievements.some(a => a.achievementId === achievement.id)) {
          progress.achievements.push({
            achievementId: achievement.id,
            unlockedAt: new Date()
          });
          progress.totalExperience += achievement.rewardPoints;
        }
      }
    }
    
    await progress.save();
    
    res.json({
      success: true,
      score,
      maxScore: game.maxScore,
      percentage,
      experienceGained: Math.round(score / 2),
      message: getGameMessage(game.type, percentage)
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

// Функции генерации игровых данных
async function generateMemoryGameData(language) {
  const Alphabet = require('../models/Alphabet');
  const letters = await Alphabet.find({ language })
    .select('letter wordExample imageUrl')
    .limit(8)
    .sort('order');
  
  const cards = [];
  letters.forEach(letter => {
    // Добавляем каждую букву дважды для пары
    cards.push({
      id: `${letter._id}_1`,
      letter: letter.letter,
      word: letter.wordExample[language === 'kazakh' ? 'kazakh' : 'russian'],
      image: letter.imageUrl
    });
    cards.push({
      id: `${letter._id}_2`,
      letter: letter.letter,
      word: letter.wordExample[language === 'kazakh' ? 'kazakh' : 'russian'],
      image: letter.imageUrl
    });
  });
  
  // Перемешиваем карты
  return shuffleArray(cards);
}

async function generateMatchingGameData(language) {
  const Alphabet = require('../models/Alphabet');
  const letters = await Alphabet.find({ language })
    .select('letter pronunciation wordExample')
    .limit(6)
    .sort('order');
  
  const items = [];
  letters.forEach(letter => {
    items.push({
      type: 'letter',
      value: letter.letter,
      match: letter.wordExample[language === 'kazakh' ? 'kazakh' : 'russian']
    });
    items.push({
      type: 'word',
      value: letter.wordExample[language === 'kazakh' ? 'kazakh' : 'russian'],
      match: letter.letter
    });
  });
  
  return shuffleArray(items);
}

async function generateQuizGameData(language) {
  const Alphabet = require('../models/Alphabet');
  const letters = await Alphabet.find({ language })
    .select('letter wordExample pronunciation')
    .limit(10)
    .sort('order');
  
  const questions = [];
  
  for (let i = 0; i < Math.min(5, letters.length); i++) {
    const letter = letters[i];
    const otherLetters = letters.filter(l => l._id.toString() !== letter._id.toString());
    const options = shuffleArray([
      letter.wordExample[language === 'kazakh' ? 'kazakh' : 'russian'],
      ...otherLetters.slice(0, 3).map(l => l.wordExample[language === 'kazakh' ? 'kazakh' : 'russian'])
    ]);
    
    questions.push({
      question: `"${letter.letter}" әрпі қандай сөз?`,
      answer: letter.wordExample[language === 'kazakh' ? 'kazakh' : 'russian'],
      options,
      correctIndex: options.indexOf(letter.wordExample[language === 'kazakh' ? 'kazakh' : 'russian'])
    });
  }
  
  return questions;
}

function shuffleArray(array) {
  for (let i = array.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [array[i], array[j]] = [array[j], array[i]];
  }
  return array;
}

function getGameMessage(type, percentage) {
  if (percentage >= 90) return 'Тамаша! Сіз шеберсіз!';
  if (percentage >= 70) return 'Жақсы! Жалғастырыңыз!';
  if (percentage >= 50) return 'Жарайсыз! Тағы да ойнаңыз!';
  return 'Қайта байқап көріңіз!';
}

module.exports = router;