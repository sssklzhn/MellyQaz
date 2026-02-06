// // routes/adminRoutes.js
// const express = require('express');
// const router = express.Router();
// const adminController = require('../controllers/adminController');
// const { protect, admin } = require('../middleware/authMiddleware');

// // ВСЕ маршруты защищены аутентификацией и правами админа
// router.use(protect);
// router.use(admin);

// // Пользователи
// router.get('/users', adminController.getAllUsers);
// router.get('/users/search', adminController.searchUsers);
// router.get('/users/:id', adminController.getUserDetails);
// router.patch('/users/:id/balance', adminController.updateUserBalance);
// router.patch('/users/:id/role', adminController.updateUserRole);
// router.patch('/users/:id/status', adminController.toggleUserStatus);

// // Статистика
// router.get('/statistics', adminController.getStatistics);

// // Тестовый маршрут для проверки прав админа
// router.get('/test', (req, res) => {
//   res.json({
//     success: true,
//     message: 'Вы авторизованы как администратор!',
//     user: {
//       id: req.user._id,
//       username: req.user.username,
//       role: req.user.role
//     }
//   });
// });

// module.exports = router;
// routes/adminRoutes.js
const express = require('express');
const router = express.Router();
const adminController = require('../controllers/adminController');
const { protect, admin } = require('../middleware/authMiddleware');

// ВСЕ маршруты защищены аутентификацией и правами админа
router.use(protect);
router.use(admin);

// ============ ПАЙДАЛАНУШЫ БАСҚАРУ ============

// Пользователи
router.get('/users', adminController.getAllUsers);
router.get('/users/search', adminController.searchUsers);
router.get('/users/:id', adminController.getUserDetails);
router.get('/users/:id/full', adminController.getUserFullDetails); // ЖАҢА
router.get('/users/:id/activities', adminController.getUserActivities); // ЖАҢА
router.patch('/users/:id/balance', adminController.updateUserBalance);
router.patch('/users/:id/role', adminController.updateUserRole);
router.patch('/users/:id/status', adminController.toggleUserStatus);
router.put('/users/:id', adminController.updateUser); // ЖАҢА

// ============ СТАТИСТИКА ЖӘНЕ ЕСЕП БЕРУ ============

// Статистика
router.get('/statistics', adminController.getStatistics);
router.get('/statistics/full', adminController.getFullStatistics); // ЖАҢА

// Есеп беру
router.get('/reports/monthly', adminController.getMonthlyReport); // ЖАҢА

// ============ ЖҮЙЕ ЖӘНЕ БАСҚАРУ ============

// Тапсырмалар
router.get('/tasks', adminController.getAdminTasks); // ЖАҢА

// Жүйе ақпараты
router.get('/system/info', adminController.getSystemInfo); // ЖАҢА

// ============ ТЕСТ ЖӘНЕ БАҚЫЛАУ ============

// Тестовый маршрут для проверки прав админа
router.get('/test', (req, res) => {
  res.json({
    success: true,
    message: 'Сіз администратор ретінде авторизацияландыңыз!',
    user: {
      id: req.user._id,
      username: req.user.username,
      email: req.user.email,
      role: req.user.role
    }
  });
});

// Жүйе дұрыс жұмыс істеп тұрғанын тексеру
router.get('/health', (req, res) => {
  res.json({
    success: true,
    timestamp: new Date().toISOString(),
    status: 'active',
    version: '2.1.0',
    adminPanel: true
  });
});

module.exports = router;