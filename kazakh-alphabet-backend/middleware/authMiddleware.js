// middleware/authMiddleware.js
const jwt = require('jsonwebtoken');
const User = require('../models/User');

// Middleware для проверки JWT токена
const protect = async (req, res, next) => {
  let token;

  // Проверяем заголовок Authorization
  if (
    req.headers.authorization &&
    req.headers.authorization.startsWith('Bearer')
  ) {
    try {
      // Извлекаем токен из заголовка
      token = req.headers.authorization.split(' ')[1];

      // Верифицируем токен
      const decoded = jwt.verify(token, process.env.JWT_SECRET || 'default_secret_key_for_development_123');

      // Находим пользователя по ID из токена (исключаем пароль)
      req.user = await User.findById(decoded.userId).select('-password');

      if (!req.user) {
        return res.status(401).json({
          success: false,
          message: 'Пользователь не найден'
        });
      }

      next();
    } catch (error) {
      console.error('❌ Ошибка проверки токена:', error);
      return res.status(401).json({
        success: false,
        message: 'Недействительный токен'
      });
    }
  }

  if (!token) {
    return res.status(401).json({
      success: false,
      message: 'Требуется авторизация'
    });
  }
};

// Middleware для проверки прав администратора
const admin = (req, res, next) => {
  if (req.user && req.user.role === 'admin') {
    next();
  } else {
    return res.status(403).json({
      success: false,
      message: 'Требуются права администратора'
    });
  }
};

module.exports = { protect, admin };