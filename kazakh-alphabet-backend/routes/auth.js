// const express = require('express');
// const router = express.Router();
// const jwt = require('jsonwebtoken');
// const bcrypt = require('bcryptjs');
// const User = require('../models/User');

// // Регистрация
// router.post('/register', async (req, res) => {
//   try {
//     console.log('📝 Получен запрос на регистрацию:', req.body);
    
//     const { username, email, password, theme, language } = req.body;
    
//     // Простая валидация
//     if (!username || !email || !password) {
//       return res.status(400).json({ 
//         success: false,
//         message: 'Все поля обязательны' 
//       });
//     }
    
//     if (password.length < 6) {
//       return res.status(400).json({ 
//         success: false,
//         message: 'Пароль должен быть не менее 6 символов' 
//       });
//     }
    
//     // Проверка существования пользователя
//     const existingUser = await User.findOne({ 
//       $or: [{ email: email.toLowerCase() }, { username }] 
//     });
    
//     if (existingUser) {
//       return res.status(400).json({ 
//         success: false,
//         message: 'Пользователь уже существует' 
//       });
//     }
    
//     // Хеширование пароля
//     const salt = await bcrypt.genSalt(10);
//     const hashedPassword = await bcrypt.hash(password, salt);
    
//     // Создание пользователя
//     const user = new User({
//       username,
//       email: email.toLowerCase(),
//       password: hashedPassword, // Сохраняем хешированный пароль
//       theme: theme || 'unisex',
//       language: language || 'kazakh',
//       profileProgress: {
//         alphabetLearned: 0,
//         testsCompleted: 0,
//         gamesPlayed: 0,
//         totalScore: 0
//       }
//     });
    
//     // Сохранение пользователя
//     await user.save();
//     console.log('✅ Пользователь создан:', user._id);
    
//     // Создание JWT токена
//     const token = jwt.sign(
//       { userId: user._id, email: user.email }, 
//       process.env.JWT_SECRET || 'default_secret_key_for_development_123', 
//       { expiresIn: '7d' }
//     );
    
//     // Ответ без пароля
//     const userResponse = {
//       id: user._id,
//       username: user.username,
//       email: user.email,
//       theme: user.theme,
//       language: user.language,
//       profileProgress: user.profileProgress,
//       createdAt: user.createdAt
//     };
    
//     res.status(201).json({
//       success: true,
//       message: 'Регистрация успешна!',
//       token,
//       user: userResponse
//     });
    
//   } catch (error) {
//     console.error('❌ Ошибка при регистрации:', error);
    
//     // Более информативные ошибки
//     let errorMessage = 'Ошибка сервера';
//     if (error.code === 11000) {
//       errorMessage = 'Пользователь с таким email или именем уже существует';
//     }
    
//     res.status(500).json({ 
//       success: false,
//       message: errorMessage,
//       error: process.env.NODE_ENV === 'development' ? error.message : undefined
//     });
//   }
// });
// router.post('/register', async (req, res) => {
//   try {
//     console.log('📝 Регистрация получена:', req.body);
//     console.log('📦 Headers:', req.headers);
    
//     // Временный успешный ответ
//     res.status(201).json({
//       success: true,
//       message: 'Регистрация успешна (тестовый режим)',
//       token: 'test_token_' + Date.now(),
//       user: {
//         id: 'temp_' + Date.now(),
//         username: req.body.username,
//         email: req.body.email
//       }
//     });
    
//   } catch (error) {
//     console.error('❌ Ошибка:', error);
//     res.status(200).json({
//       success: false,
//       message: 'Тестовая ошибка: ' + error.message
//     });
//   }
// });

// // Простой тестовый маршрут для логина
// router.post('/login', async (req, res) => {
//   console.log('🔐 Логин получен:', req.body);
  
//   res.json({
//     success: true,
//     message: 'Логин успешен (тестовый режим)',
//     token: 'test_login_token_' + Date.now(),
//     user: {
//       id: 'test_user',
//       username: 'testuser',
//       email: req.body.email
//     }
//   });
// });
// // Авторизация
// router.post('/login', async (req, res) => {
//   try {
//     console.log('🔐 Получен запрос на авторизацию:', req.body);
    
//     const { email, password } = req.body;
    
//     if (!email || !password) {
//       return res.status(400).json({ 
//         success: false,
//         message: 'Email и пароль обязательны' 
//       });
//     }
    
//     // Поиск пользователя
//     const user = await User.findOne({ email: email.toLowerCase() });
    
//     if (!user) {
//       return res.status(400).json({ 
//         success: false,
//         message: 'Неверный email или пароль' 
//       });
//     }
    
//     // Проверка пароля
//     const isPasswordValid = await bcrypt.compare(password, user.password);
    
//     if (!isPasswordValid) {
//       return res.status(400).json({ 
//         success: false,
//         message: 'Неверный email или пароль' 
//       });
//     }
    
//     // Создание JWT токена
//     const token = jwt.sign(
//       { userId: user._id, email: user.email }, 
//       process.env.JWT_SECRET || 'default_secret_key_for_development_123', 
//       { expiresIn: '7d' }
//     );
    
//     // Ответ без пароля
//     const userResponse = {
//       id: user._id,
//       username: user.username,
//       email: user.email,
//       theme: user.theme,
//       language: user.language,
//       profileProgress: user.profileProgress,
//       createdAt: user.createdAt
//     };
    
//     res.json({
//       success: true,
//       message: 'Авторизация успешна',
//       token,
//       user: userResponse
//     });
    
//   } catch (error) {
//     console.error('❌ Ошибка при авторизации:', error);
//     res.status(500).json({ 
//       success: false,
//       message: 'Ошибка сервера при авторизации',
//       error: error.message 
//     });
//   }
// });

// module.exports = router;


const express = require('express');
const router = express.Router();
const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');
const User = require('../models/User');

// ============ РЕГИСТРАЦИЯ ============
router.post('/register', async (req, res) => {
  try {
    console.log('📝 Получен запрос на регистрацию:', req.body);
    
    const { username, email, password, theme, language } = req.body;
    
    // Простая валидация
    if (!username || !email || !password) {
      return res.status(400).json({ 
        success: false,
        message: 'Все поля обязательны' 
      });
    }
    
    if (password.length < 6) {
      return res.status(400).json({ 
        success: false,
        message: 'Пароль должен быть не менее 6 символов' 
      });
    }
    
    // Проверка существования пользователя
    const existingUser = await User.findOne({ 
      $or: [{ email: email.toLowerCase() }, { username }] 
    });
    
    if (existingUser) {
      return res.status(400).json({ 
        success: false,
        message: 'Пользователь уже существует' 
      });
    }
    
    // Хеширование пароля
    const salt = await bcrypt.genSalt(10);
    const hashedPassword = await bcrypt.hash(password, salt);
    
    // Создание пользователя
    const user = new User({
      username,
      email: email.toLowerCase(),
      password: hashedPassword,
      theme: theme || 'unisex',
      language: language || 'kazakh',
      profileProgress: {
        alphabetLearned: 0,
        testsCompleted: 0,
        gamesPlayed: 0,
        totalScore: 0
      }
    });
    
    // Сохранение пользователя
    await user.save();
    console.log('✅ Пользователь создан:', user._id);
    
    // Создание JWT токена (РОЛЬДІ ҚОСУ!)
    const token = jwt.sign(
      { 
        userId: user._id, 
        email: user.email,
        role: user.role // 👈 РОЛЬДІ ҚОСЫҢЫЗ!
      }, 
      process.env.JWT_SECRET || 'default_secret_key_for_development_123', 
      { expiresIn: '7d' }
    );
    
    // Ответ без пароля (РОЛЬДІ ҚОСУ!)
    const userResponse = {
      id: user._id,
      username: user.username,
      email: user.email,
      role: user.role, // 👈 РОЛЬДІ ҚОСЫҢЫЗ!
      theme: user.theme,
      language: user.language,
      profileProgress: user.profileProgress,
      createdAt: user.createdAt
    };
    
    res.status(201).json({
      success: true,
      message: 'Регистрация успешна!',
      token,
      user: userResponse
    });
    
  } catch (error) {
    console.error('❌ Ошибка при регистрации:', error);
    
    let errorMessage = 'Ошибка сервера';
    if (error.code === 11000) {
      errorMessage = 'Пользователь с таким email или именем уже существует';
    }
    
    res.status(500).json({ 
      success: false,
      message: errorMessage,
      error: process.env.NODE_ENV === 'development' ? error.message : undefined
    });
  }
});

// ============ АВТОРИЗАЦИЯ ============
router.post('/login', async (req, res) => {
  try {
    console.log('🔐 Получен запрос на авторизацию:', req.body);
    
    const { email, password } = req.body;
    
    if (!email || !password) {
      return res.status(400).json({ 
        success: false,
        message: 'Email и пароль обязательны' 
      });
    }
    
    // Поиск пользователя (РОЛЬДІ СҮЗЕКШІМЕН ҚОСУ!)
    const user = await User.findOne({ email: email.toLowerCase() })
      .select('+password'); // парольді де алу үшін
    
    if (!user) {
      return res.status(400).json({ 
        success: false,
        message: 'Неверный email или пароль' 
      });
    }
    
    // Проверка пароля
    const isPasswordValid = await bcrypt.compare(password, user.password);
    
    if (!isPasswordValid) {
      return res.status(400).json({ 
        success: false,
        message: 'Неверный email или пароль' 
      });
    }
    
    // Создание JWT токена (РОЛЬДІ ҚОСУ!)
    const token = jwt.sign(
      { 
        userId: user._id, 
        email: user.email,
        role: user.role // 👈 РОЛЬДІ ҚОСЫҢЫЗ!
      }, 
      process.env.JWT_SECRET || 'default_secret_key_for_development_123', 
      { expiresIn: '7d' }
    );
    
    // Ответ без пароля (РОЛЬДІ ҚОСУ!)
    const userResponse = {
      id: user._id,
      username: user.username,
      email: user.email,
      role: user.role, // 👈 РОЛЬДІ ҚОСЫҢЫЗ!
      theme: user.theme,
      language: user.language,
      profileProgress: user.profileProgress,
      balance: user.balance || 0,
      isActive: user.isActive !== undefined ? user.isActive : true,
      createdAt: user.createdAt
    };
    
    res.json({
      success: true,
      message: 'Авторизация успешна',
      token,
      user: userResponse
    });
    
  } catch (error) {
    console.error('❌ Ошибка при авторизации:', error);
    res.status(500).json({ 
      success: false,
      message: 'Ошибка сервера при авторизации',
      error: error.message 
    });
  }
});

module.exports = router;