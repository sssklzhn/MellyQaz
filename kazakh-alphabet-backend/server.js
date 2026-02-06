// const express = require('express');
// const mongoose = require('mongoose');
// const cors = require('cors');
// const dotenv = require('dotenv');
// const adminRoutes = require('./routes/admin');

// dotenv.config();

// const app = express();
// const PORT = process.env.PORT || 5000;
// app.use((req, res, next) => {
//   console.log(`${req.method} ${req.url} - Origin: ${req.headers.origin}`);
  
//   // Разрешаем все origins
//   res.header('Access-Control-Allow-Origin', req.headers.origin || '*');
//   res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS, PATCH');
//   res.header('Access-Control-Allow-Headers', 'Origin, X-Requested-With, Content-Type, Accept, Authorization');
//   res.header('Access-Control-Allow-Credentials', 'true');
  
//   // Обрабатываем preflight запросы
//   if (req.method === 'OPTIONS') {
//     return res.sendStatus(200);
//   }
  
//   next();
// });
// // Улучшенный CORS
// // app.use(cors({
// //   origin: ['http://localhost:8080', 'http://localhost:8081', 'http://localhost:3000', 'http://localhost:5173', 'http://localhost:8082'],
// //   credentials: true,
// //   methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
// //   allowedHeaders: ['Content-Type', 'Authorization', 'Accept']
// // }));

// // Обработка preflight запросов для всех маршрутов
// // app.options('*', (req, res) => {
// //   res.header('Access-Control-Allow-Origin', req.headers.origin || '*');
// //   res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
// //   res.header('Access-Control-Allow-Headers', 'Content-Type, Authorization, Accept');
// //   res.header('Access-Control-Allow-Credentials', 'true');
// //   res.sendStatus(200);
// // });

// app.use(express.json());
// app.use(express.urlencoded({ extended: true }));

// // Подключение к MongoDB
// const mongoURI = process.env.MONGODB_URI || 'mongodb://127.0.0.1:27017/kazakh_alphabet';

// mongoose.connect(mongoURI)
//   .then(() => {
//     console.log('✅ MongoDB подключен успешно');
//     console.log(`📊 База данных: ${mongoose.connection.db.databaseName}`);
//   })
//   .catch(err => {
//     console.error('❌ Ошибка подключения MongoDB:', err.message);
//   });

// // Импорт маршрутов
// const authRoutes = require('./routes/auth');
// const alphabetRoutes = require('./routes/alphabet');
// const testRoutes = require('./routes/tests');
// const gameRoutes = require('./routes/games');
// const profileRoutes = require('./routes/profile');
// const leaderboardRoutes = require('./routes/leaderboard');
// const adminRoutes = require('./routes/admin');

// // Регистрация маршрутов
// app.use('/api/auth', authRoutes);
// app.use('/api/alphabet', alphabetRoutes);
// app.use('/api/tests', testRoutes);
// app.use('/api/games', gameRoutes);
// app.use('/api/profile', profileRoutes);
// app.use('/api/leaderboard', leaderboardRoutes);
// app.use('/api/admin', adminRoutes);

// // Тестовый маршрут
// // app.get('/', (req, res) => {
// //   res.json({
// //     message: 'Melly Қазақ әліпбиі API',
// //     version: '2.0.0',
// //     endpoints: {
// //       auth: ['POST /api/auth/register', 'POST /api/auth/login', 'POST /api/auth/verify'],
// //       alphabet: ['GET /api/alphabet/:language', 'GET /api/alphabet/letter/:id'],
// //       tests: ['GET /api/tests/:language', 'GET /api/tests/test/:id', 'POST /api/tests/submit/:testId'],
// //       games: ['GET /api/games/:language', 'GET /api/games/game/:id', 'POST /api/games/submit/:gameId'],
// //       profile: ['GET /api/profile/:userId', 'PUT /api/profile/:userId', 'GET /api/profile/stats/:userId'],
// //       leaderboard: ['GET /api/leaderboard/experience/:language', 'GET /api/leaderboard/streak/:language']
// //     }
// //   });
// // });

// app.get('/', (req, res) => {
//   res.json({
//     message: 'Melly Қазақ әліпбиі API',
//     version: '2.1.0', // Увеличьте версию
//     endpoints: {
//       auth: ['POST /api/auth/register', 'POST /api/auth/login'],
//       admin: ['GET /api/admin/users', 'PATCH /api/admin/users/:id/balance', 'GET /api/admin/statistics'],
//       alphabet: ['GET /api/alphabet/:language', 'GET /api/alphabet/letter/:id'],
//       tests: ['GET /api/tests/:language', 'GET /api/tests/test/:id', 'POST /api/tests/submit/:testId'],
//       games: ['GET /api/games/:language', 'GET /api/games/game/:id', 'POST /api/games/submit/:gameId'],
//       profile: ['GET /api/profile/:userId', 'PUT /api/profile/:userId', 'GET /api/profile/stats/:userId'],
//       leaderboard: ['GET /api/leaderboard/experience/:language', 'GET /api/leaderboard/streak/:language']
//     },
//     admin: {
//       note: 'Для доступа к админ-панели используйте токен администратора',
//       defaultAdmin: 'admin@melly.kz'
//     }
//   });
// });

// // Запуск сервера
// app.listen(PORT, () => {
//   console.log('\n' + '='.repeat(60));
//   console.log('🚀 Melly Қазақ әліпбиі API запущен!');
//   console.log('='.repeat(60));
//   console.log(`🌐 Сервер: http://localhost:${PORT}`);
//   console.log(`📚 Документация: http://localhost:${PORT}/`);
//   console.log('='.repeat(60));
//   console.log('📋 Доступные функции:');
//   console.log('• Полный казахский и русский алфавит с аудио');
//   console.log('• Интерактивные тесты с разной сложностью');
//   console.log('• Мини-игры: память, викторина, сопоставление');
//   console.log('='.repeat(60));
// });


const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const dotenv = require('dotenv');

dotenv.config();

const app = express();
const PORT = process.env.PORT || 5000;

app.use((req, res, next) => {
  console.log(`${req.method} ${req.url} - Origin: ${req.headers.origin}`);
  
  // Разрешаем все origins
  res.header('Access-Control-Allow-Origin', req.headers.origin || '*');
  res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS, PATCH');
  res.header('Access-Control-Allow-Headers', 'Origin, X-Requested-With, Content-Type, Accept, Authorization');
  res.header('Access-Control-Allow-Credentials', 'true');
  
  // Обрабатываем preflight запросы
  if (req.method === 'OPTIONS') {
    return res.sendStatus(200);
  }
  
  next();
});

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Подключение к MongoDB
const mongoURI = process.env.MONGODB_URI || 'mongodb://127.0.0.1:27017/kazakh_alphabet';

mongoose.connect(mongoURI)
  .then(() => {
    console.log('✅ MongoDB подключен успешно');
    console.log(`📊 База данных: ${mongoose.connection.db.databaseName}`);
  })
  .catch(err => {
    console.error('❌ Ошибка подключения MongoDB:', err.message);
  });

// Импорт маршрутов - ОБРАТИТЕ ВНИМАНИЕ НА ИМЕНА ФАЙЛОВ!
const authRoutes = require('./routes/auth');
const alphabetRoutes = require('./routes/alphabet');
const testRoutes = require('./routes/tests');
const gameRoutes = require('./routes/games');
const profileRoutes = require('./routes/profile');
const leaderboardRoutes = require('./routes/leaderboard');
const adminRoutes = require('./routes/adminRoutes'); // ← ИЗМЕНЕНО: adminRoutes вместо admin

// Регистрация маршрутов
app.use('/api/auth', authRoutes);
app.use('/api/alphabet', alphabetRoutes);
app.use('/api/tests', testRoutes);
app.use('/api/games', gameRoutes);
app.use('/api/profile', profileRoutes);
app.use('/api/leaderboard', leaderboardRoutes);
app.use('/api/admin', adminRoutes); // ← использует исправленный импорт

app.get('/', (req, res) => {
  res.json({
    message: 'Melly Қазақ әліпбиі API',
    version: '2.1.0',
    endpoints: {
      auth: ['POST /api/auth/register', 'POST /api/auth/login'],
      admin: ['GET /api/admin/users', 'PATCH /api/admin/users/:id/balance', 'GET /api/admin/statistics'],
      alphabet: ['GET /api/alphabet/:language', 'GET /api/alphabet/letter/:id'],
      tests: ['GET /api/tests/:language', 'GET /api/tests/test/:id', 'POST /api/tests/submit/:testId'],
      games: ['GET /api/games/:language', 'GET /api/games/game/:id', 'POST /api/games/submit/:gameId'],
      profile: ['GET /api/profile/:userId', 'PUT /api/profile/:userId', 'GET /api/profile/stats/:userId'],
      leaderboard: ['GET /api/leaderboard/experience/:language', 'GET /api/leaderboard/streak/:language']
    },
    admin: {
      note: 'Для доступа к админ-панели используйте токен администратора',
      defaultAdmin: 'admin@melly.kz'
    }
  });
});

// Запуск сервера
app.listen(PORT, () => {
  console.log('\n' + '='.repeat(60));
  console.log('🚀 Melly Қазақ әліпбиі API запущен!');
  console.log('='.repeat(60));
  console.log(`🌐 Сервер: http://localhost:${PORT}`);
  console.log(`📚 Документация: http://localhost:${PORT}/`);
  console.log('='.repeat(60));
  console.log('📋 Доступные функции:');
  console.log('• Полный казахский и русский алфавит с аудио');
  console.log('• Интерактивные тесты с разной сложностью');
  console.log('• Мини-игры: память, викторина, сопоставление');
  console.log('• Админ-панель для управления пользователями');
  console.log('='.repeat(60));
});

//admin@melly.kz
//AdminMelly2024!