const express = require('express');
const router = express.Router();
const mongoose = require('mongoose');

// Простая модель алфавита
const AlphabetSchema = new mongoose.Schema({
  letter: { 
    type: String, 
    required: true,
    trim: true 
  },
  language: { 
    type: String, 
    required: true, 
    enum: ['kazakh', 'russian'],
    default: 'kazakh'
  },
  pronunciation: { 
    type: String, 
    required: true 
  },
  wordExample: {
    kazakh: { 
      type: String, 
      required: true,
      trim: true
    },
    russian: { 
      type: String, 
      required: true,
      trim: true
    }
  },
  imageUrl: { 
    type: String,
    default: ''
  },
  soundUrl: { 
    type: String,
    default: ''
  },
  order: { 
    type: Number, 
    required: true,
    min: 0
  },
  createdAt: { 
    type: Date, 
    default: Date.now 
  }
});

const Alphabet = mongoose.model('Alphabet', AlphabetSchema);

// Получить все буквы для языка
router.get('/:language', async (req, res) => {
  try {
    const { language } = req.params;
    const letters = await Alphabet.find({ language }).sort('order');
    
    res.json({
      success: true,
      count: letters.length,
      letters
    });
    
  } catch (error) {
    console.error('Ошибка получения букв:', error);
    res.status(500).json({ 
      success: false,
      message: 'Ошибка сервера при получении букв',
      error: error.message 
    });
  }
});

// Получить конкретную букву
router.get('/letter/:id', async (req, res) => {
  try {
    const letter = await Alphabet.findById(req.params.id);
    
    if (!letter) {
      return res.status(404).json({ 
        success: false,
        message: 'Буква не найдена' 
      });
    }
    
    res.json({
      success: true,
      letter
    });
    
  } catch (error) {
    console.error('Ошибка получения буквы:', error);
    res.status(500).json({ 
      success: false,
      message: 'Ошибка сервера при получении буквы',
      error: error.message 
    });
  }
});

// Заполнить базу тестовыми данными
router.post('/seed', async (req, res) => {
  try {
    await Alphabet.deleteMany({});
    
    const kazakhAlphabet = [
      { letter: 'Ә', language: 'kazakh', pronunciation: 'æ', wordExample: { kazakh: 'Әже', russian: 'Бабушка' }, order: 1 },
      { letter: 'Ө', language: 'kazakh', pronunciation: 'œ', wordExample: { kazakh: 'Өрмек', russian: 'Паутина' }, order: 2 },
      { letter: 'Ү', language: 'kazakh', pronunciation: 'y', wordExample: { kazakh: 'Үй', russian: 'Дом' }, order: 3 },
      { letter: 'А', language: 'kazakh', pronunciation: 'a', wordExample: { kazakh: 'Алма', russian: 'Яблоко' }, order: 4 },
      { letter: 'Б', language: 'kazakh', pronunciation: 'b', wordExample: { kazakh: 'Бауыр', russian: 'Печень' }, order: 5 },
      { letter: 'В', language: 'kazakh', pronunciation: 'v', wordExample: { kazakh: 'Ваза', russian: 'Ваза' }, order: 6 },
      { letter: 'Г', language: 'kazakh', pronunciation: 'g', wordExample: { kazakh: 'Гүл', russian: 'Цветок' }, order: 7 },
      { letter: 'Д', language: 'kazakh', pronunciation: 'd', wordExample: { kazakh: 'Дос', russian: 'Друг' }, order: 8 },
      { letter: 'Е', language: 'kazakh', pronunciation: 'je', wordExample: { kazakh: 'Ел', russian: 'Страна' }, order: 9 },
      { letter: 'Ж', language: 'kazakh', pronunciation: 'zh', wordExample: { kazakh: 'Жол', russian: 'Дорога' }, order: 10 },
    ];
    
    const russianAlphabet = [
      { letter: 'А', language: 'russian', pronunciation: 'a', wordExample: { kazakh: 'Алма', russian: 'Яблоко' }, order: 1 },
      { letter: 'Б', language: 'russian', pronunciation: 'b', wordExample: { kazakh: 'Бал', russian: 'Мёд' }, order: 2 },
      { letter: 'В', language: 'russian', pronunciation: 'v', wordExample: { kazakh: 'Ваза', russian: 'Ваза' }, order: 3 },
      { letter: 'Г', language: 'russian', pronunciation: 'g', wordExample: { kazakh: 'Гүл', russian: 'Цветок' }, order: 4 },
      { letter: 'Д', language: 'russian', pronunciation: 'd', wordExample: { kazakh: 'Дос', russian: 'Друг' }, order: 5 },
      { letter: 'Е', language: 'russian', pronunciation: 'ye', wordExample: { kazakh: 'Ел', russian: 'Страна' }, order: 6 },
      { letter: 'Ё', language: 'russian', pronunciation: 'yo', wordExample: { kazakh: 'Ёлка', russian: 'Ёлка' }, order: 7 },
      { letter: 'Ж', language: 'russian', pronunciation: 'zh', wordExample: { kazakh: 'Жол', russian: 'Дорога' }, order: 8 },
      { letter: 'З', language: 'russian', pronunciation: 'z', wordExample: { kazakh: 'Зер', russian: 'Зерно' }, order: 9 },
      { letter: 'И', language: 'russian', pronunciation: 'ee', wordExample: { kazakh: 'Ит', russian: 'Собака' }, order: 10 },
    ];
    
    await Alphabet.insertMany([...kazakhAlphabet, ...russianAlphabet]);
    
    res.json({
      success: true,
      message: 'База данных заполнена тестовыми данными',
      kazakhLetters: kazakhAlphabet.length,
      russianLetters: russianAlphabet.length
    });
    
  } catch (error) {
    console.error('Ошибка заполнения базы:', error);
    res.status(500).json({ 
      success: false,
      message: 'Ошибка сервера при заполнении базы',
      error: error.message 
    });
  }
});

module.exports = router;