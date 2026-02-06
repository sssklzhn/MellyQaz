// const mongoose = require('mongoose');
// const bcrypt = require('bcryptjs');

// const UserSchema = new mongoose.Schema({
//   username: { 
//     type: String, 
//     required: true, 
//     unique: true,
//     trim: true,
//     minlength: 3
//   },
//   email: { 
//     type: String, 
//     required: true, 
//     unique: true,
//     trim: true,
//     lowercase: true
//   },
//   password: { 
//     type: String, 
//     required: true,
//     minlength: 6
//   },
//   // ДОБАВЛЯЕМ РОЛЬ
//   role: {
//     type: String,
//     enum: ['user', 'admin'],
//     default: 'user'
//   },
//   language: { 
//     type: String, 
//     default: 'kazakh'
//   },
//   theme: { 
//     type: String, 
//     default: 'unisex'
//   },
//   // ДОБАВЛЯЕМ БАЛАНС/БАЛЛЫ
//   balance: {
//     type: Number,
//     default: 0
//   },
//   profileProgress: {
//     alphabetLearned: { type: Number, default: 0 },
//     testsCompleted: { type: Number, default: 0 },
//     gamesPlayed: { type: Number, default: 0 },
//     totalScore: { type: Number, default: 0 }
//   },
//   // ДОБАВЛЯЕМ СТАТУС БЛОКИРОВКИ
//   isActive: {
//     type: Boolean,
//     default: true
//   },
//   // ДОБАВЛЯЕМ ДАТУ ПОСЛЕДНЕГО ВИЗИТА
//   lastLogin: {
//     type: Date,
//     default: Date.now
//   },
//   createdAt: { 
//     type: Date, 
//     default: Date.now 
//   },
//   updatedAt: { 
//     type: Date, 
//     default: Date.now 
//   }
// });

// // Автоматическое обновление updatedAt
// UserSchema.pre('save', function(next) {
//   this.updatedAt = Date.now();
//   next();
// });

// // Метод для сравнения паролей
// UserSchema.methods.comparePassword = async function(candidatePassword) {
//   try {
//     return await bcrypt.compare(candidatePassword, this.password);
//   } catch (error) {
//     console.error('Ошибка при сравнении паролей:', error);
//     return false;
//   }
// };

// const User = mongoose.model('User', UserSchema);

// module.exports = User;

const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');

const UserSchema = new mongoose.Schema({
  username: { 
    type: String, 
    required: true, 
    unique: true,
    trim: true,
    minlength: 3
  },
  email: { 
    type: String, 
    required: true, 
    unique: true,
    trim: true,
    lowercase: true
  },
  password: { 
    type: String, 
    required: true,
    minlength: 6
  },
  role: {
    type: String,
    enum: ['user', 'admin'],
    default: 'user'
  },
  language: { 
    type: String, 
    default: 'kazakh'
  },
  theme: { 
    type: String, 
    default: 'unisex'
  },
  balance: {
    type: Number,
    default: 0
  },
  profileProgress: {
    alphabetLearned: { type: Number, default: 0 },
    testsCompleted: { type: Number, default: 0 },
    gamesPlayed: { type: Number, default: 0 },
    totalScore: { type: Number, default: 0 }
  },
  isActive: {
    type: Boolean,
    default: true
  },
  lastLogin: {
    type: Date,
    default: Date.now
  },
  createdAt: { 
    type: Date, 
    default: Date.now 
  },
  updatedAt: { 
    type: Date, 
    default: Date.now 
  }
});

// ВАРИАНТ 1: Безопасный хук с проверкой next
UserSchema.pre('save', function(next) {
  this.updatedAt = Date.now();
  
  // Проверяем, является ли next функцией
  if (typeof next === 'function') {
    return next();
  }
  // Если next не функция, просто возвращаем промис
  return Promise.resolve();
});

// ВАРИАНТ 2: Используем async/await (рекомендуется)
// UserSchema.pre('save', async function() {
//   this.updatedAt = Date.now();
//   // Асинхронный хук, next не нужен
// });

// ВАРИАНТ 3: Удалить хук и использовать timestamps (самый простой)
// const UserSchema = new mongoose.Schema({
//   // ваши поля
// }, {
//   timestamps: { createdAt: 'createdAt', updatedAt: 'updatedAt' }
// });

// Метод для сравнения паролей
UserSchema.methods.comparePassword = async function(candidatePassword) {
  try {
    return await bcrypt.compare(candidatePassword, this.password);
  } catch (error) {
    console.error('Ошибка при сравнении паролей:', error);
    return false;
  }
};

const User = mongoose.model('User', UserSchema);

module.exports = User;