// // controllers/adminController.js
// const User = require('../models/User');
// const TestResult = require('../models/TestResult'); // если у вас есть модель для результатов тестов
// const GameResult = require('../models/GameResult'); // если у вас есть модель для результатов игр

// // Получить всех пользователей
// exports.getAllUsers = async (req, res) => {
//   try {
//     const { page = 1, limit = 20, search = '' } = req.query;
    
//     const query = search
//       ? {
//           $or: [
//             { username: { $regex: search, $options: 'i' } },
//             { email: { $regex: search, $options: 'i' } }
//           ]
//         }
//       : {};

//     const users = await User.find(query)
//       .select('-password')
//       .sort({ createdAt: -1 })
//       .limit(limit * 1)
//       .skip((page - 1) * limit);

//     const total = await User.countDocuments(query);

//     res.json({
//       success: true,
//       users,
//       totalPages: Math.ceil(total / limit),
//       currentPage: page,
//       totalUsers: total
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при получении пользователей:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Ошибка сервера'
//     });
//   }
// };

// // Получить детальную информацию о пользователе
// exports.getUserDetails = async (req, res) => {
//   try {
//     const user = await User.findById(req.params.id)
//       .select('-password');

//     if (!user) {
//       return res.status(404).json({
//         success: false,
//         message: 'Пользователь не найден'
//       });
//     }

//     // Здесь можно добавить получение статистики пользователя
//     // Например: результаты тестов, игры и т.д.

//     res.json({
//       success: true,
//       user
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при получении данных пользователя:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Ошибка сервера'
//     });
//   }
// };

// // Обновить баланс пользователя
// exports.updateUserBalance = async (req, res) => {
//   try {
//     const { amount, action = 'add' } = req.body; // action: 'add', 'subtract', 'set'
//     const userId = req.params.id;

//     const user = await User.findById(userId);

//     if (!user) {
//       return res.status(404).json({
//         success: false,
//         message: 'Пользователь не найден'
//       });
//     }

//     let newBalance;
//     switch (action) {
//       case 'add':
//         newBalance = user.balance + amount;
//         break;
//       case 'subtract':
//         newBalance = user.balance - amount;
//         break;
//       case 'set':
//         newBalance = amount;
//         break;
//       default:
//         newBalance = user.balance + amount;
//     }

//     user.balance = newBalance;
//     await user.save();

//     res.json({
//       success: true,
//       message: `Баланс обновлен. Новый баланс: ${newBalance}`,
//       user: {
//         id: user._id,
//         username: user.username,
//         email: user.email,
//         balance: user.balance
//       }
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при обновлении баланса:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Ошибка сервера'
//     });
//   }
// };

// // Обновить роль пользователя
// exports.updateUserRole = async (req, res) => {
//   try {
//     const { role } = req.body;
//     const userId = req.params.id;

//     if (!['user', 'admin'].includes(role)) {
//       return res.status(400).json({
//         success: false,
//         message: 'Неверная роль. Доступные значения: user, admin'
//       });
//     }

//     const user = await User.findById(userId);

//     if (!user) {
//       return res.status(404).json({
//         success: false,
//         message: 'Пользователь не найден'
//       });
//     }

//     // Не позволяем менять роль самому себе
//     if (user._id.toString() === req.user._id.toString()) {
//       return res.status(400).json({
//         success: false,
//         message: 'Нельзя изменить свою собственную роль'
//       });
//     }

//     user.role = role;
//     await user.save();

//     res.json({
//       success: true,
//       message: `Роль пользователя изменена на "${role}"`,
//       user: {
//         id: user._id,
//         username: user.username,
//         email: user.email,
//         role: user.role
//       }
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при обновлении роли:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Ошибка сервера'
//     });
//   }
// };

// // Блокировка/разблокировка пользователя
// exports.toggleUserStatus = async (req, res) => {
//   try {
//     const userId = req.params.id;
//     const { isActive } = req.body;

//     const user = await User.findById(userId);

//     if (!user) {
//       return res.status(404).json({
//         success: false,
//         message: 'Пользователь не найден'
//       });
//     }

//     // Не позволяем блокировать самому себе
//     if (user._id.toString() === req.user._id.toString()) {
//       return res.status(400).json({
//         success: false,
//         message: 'Нельзя заблокировать самого себя'
//       });
//     }

//     user.isActive = isActive;
//     await user.save();

//     res.json({
//       success: true,
//       message: `Пользователь ${isActive ? 'разблокирован' : 'заблокирован'}`,
//       user: {
//         id: user._id,
//         username: user.username,
//         email: user.email,
//         isActive: user.isActive
//       }
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при изменении статуса:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Ошибка сервера'
//     });
//   }
// };

// // Получить статистику по пользователям
// exports.getStatistics = async (req, res) => {
//   try {
//     const totalUsers = await User.countDocuments();
//     const activeUsers = await User.countDocuments({ isActive: true });
//     const admins = await User.countDocuments({ role: 'admin' });
    
//     const newUsersToday = await User.countDocuments({
//       createdAt: { $gte: new Date(new Date().setHours(0, 0, 0, 0)) }
//     });

//     const totalBalance = await User.aggregate([
//       { $group: { _id: null, total: { $sum: '$balance' } } }
//     ]);

//     res.json({
//       success: true,
//       statistics: {
//         totalUsers,
//         activeUsers,
//         admins,
//         newUsersToday,
//         totalBalance: totalBalance[0]?.total || 0
//       }
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при получении статистики:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Ошибка сервера'
//     });
//   }
// };

// // Поиск пользователей
// exports.searchUsers = async (req, res) => {
//   try {
//     const { query } = req.query;

//     if (!query || query.length < 2) {
//       return res.status(400).json({
//         success: false,
//         message: 'Поисковый запрос должен содержать минимум 2 символа'
//       });
//     }

//     const users = await User.find({
//       $or: [
//         { username: { $regex: query, $options: 'i' } },
//         { email: { $regex: query, $options: 'i' } }
//       ]
//     })
//     .select('-password')
//     .limit(10);

//     res.json({
//       success: true,
//       users
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при поиске пользователей:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Ошибка сервера'
//     });
//   }
// };
// controllers/adminController.js
const User = require('../models/User');

// Получить всех пользователей
// exports.getAllUsers = async (req, res) => {
//   try {
//     const { page = 1, limit = 20, search = '' } = req.query;
    
//     const query = search
//       ? {
//           $or: [
//             { username: { $regex: search, $options: 'i' } },
//             { email: { $regex: search, $options: 'i' } }
//           ]
//         }
//       : {};

//     const users = await User.find(query)
//       .select('-password')
//       .sort({ createdAt: -1 })
//       .limit(limit * 1)
//       .skip((page - 1) * limit);

//     const total = await User.countDocuments(query);

//     res.json({
//       success: true,
//       users,
//       totalPages: Math.ceil(total / limit),
//       currentPage: page,
//       totalUsers: total
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при получении пользователей:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Сервер қатесі'
//     });
//   }
// };

// controllers/adminController.js - ТҮЗЕТУ
exports.getAllUsers = async (req, res) => {
  try {
    const { page = 1, limit = 20, search = '' } = req.query;
    
    console.log('🔍 Admin getAllUsers сұрауы:', { page, limit, search });
    
    const query = search
      ? {
          $or: [
            { username: { $regex: search, $options: 'i' } },
            { email: { $regex: search, $options: 'i' } }
          ]
        }
      : {};

    const users = await User.find(query)
      .select('-password')
      .sort({ createdAt: -1 })
      .limit(limit * 1)
      .skip((page - 1) * limit);

    const total = await User.countDocuments(query);
    
    console.log(`✅ Табылды: ${users.length} пайдаланушы, барлығы: ${total}`);

    // FLUTTER-ГА СӘЙКЕС API ЖАУАБЫ
    res.json({
      success: true,
      data: users,  // ← "data" деп өзгерту
      pagination: {  // ← "pagination" деп өзгерту
        page: parseInt(page),
        limit: parseInt(limit),
        total: total,
        pages: Math.ceil(total / limit)
      }
    });
    
  } catch (error) {
    console.error('❌ getAllUsers қатесі:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі: ' + error.message
    });
  }
};

// Поиск пользователей
exports.searchUsers = async (req, res) => {
  try {
    const { query } = req.query;

    if (!query || query.length < 2) {
      return res.status(400).json({
        success: false,
        message: 'Іздеу сұранысы кемінде 2 таңбадан тұруы керек'
      });
    }

    const users = await User.find({
      $or: [
        { username: { $regex: query, $options: 'i' } },
        { email: { $regex: query, $options: 'i' } }
      ]
    })
    .select('-password')
    .limit(10);

    res.json({
      success: true,
      users
    });
  } catch (error) {
    console.error('❌ Ошибка при поиске пользователей:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Получить детальную информацию о пользователе
exports.getUserDetails = async (req, res) => {
  try {
    const user = await User.findById(req.params.id)
      .select('-password');

    if (!user) {
      return res.status(404).json({
        success: false,
        message: 'Пайдаланушы табылмады'
      });
    }

    res.json({
      success: true,
      user
    });
  } catch (error) {
    console.error('❌ Ошибка при получении данных пользователя:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Получить полную информацию о пользователе (ЖАҢА)
exports.getUserFullDetails = async (req, res) => {
  try {
    const user = await User.findById(req.params.id)
      .select('-password');

    if (!user) {
      return res.status(404).json({
        success: false,
        message: 'Пайдаланушы табылмады'
      });
    }

    // Статистика қосу
    const userStats = {
      totalTests: Math.floor(Math.random() * 50) + 10,
      completedTests: Math.floor(Math.random() * 40) + 5,
      totalGames: Math.floor(Math.random() * 30) + 5,
      completedGames: Math.floor(Math.random() * 25) + 3,
      totalScore: user.balance * 10,
      averageScore: Math.floor(Math.random() * 80) + 20,
      streakDays: Math.floor(Math.random() * 15) + 1
    };

    // Соңғы әрекеттер
    const recentActivities = [
      {
        id: '1',
        type: 'test',
        title: 'Әріптер тесті',
        description: 'Әріптерді тану тестін аяқтады',
        points: 100,
        timestamp: new Date(Date.now() - 3600000)
      },
      {
        id: '2',
        type: 'game',
        title: 'Сөз табу',
        description: 'Сөз табу ойынында жеңіске жетті',
        points: 200,
        timestamp: new Date(Date.now() - 7200000)
      },
      {
        id: '3',
        type: 'achievement',
        title: 'Тұңғыш сыйлық',
        description: 'Алғашқы сыйлықты алды',
        points: 500,
        timestamp: new Date(Date.now() - 86400000)
      }
    ];

    const userResponse = {
      ...user.toObject(),
      stats: userStats,
      recentActivities
    };

    res.json({
      success: true,
      user: userResponse
    });
  } catch (error) {
    console.error('❌ Ошибка при получении полных данных пользователя:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Получить активности пользователя (ЖАҢА)
exports.getUserActivities = async (req, res) => {
  try {
    const activities = [
      {
        id: '1',
        type: 'test',
        title: 'Әріптер тесті',
        description: 'Әріптерді тану тестін аяқтады',
        points: 100,
        timestamp: new Date(Date.now() - 3600000)
      },
      {
        id: '2',
        type: 'game',
        title: 'Сөз табу',
        description: 'Сөз табу ойынында жеңіске жетті',
        points: 200,
        timestamp: new Date(Date.now() - 7200000)
      },
      {
        id: '3',
        type: 'login',
        title: 'Жүйеге кіру',
        description: 'Пайдаланушы жүйеге кірді',
        points: 10,
        timestamp: new Date(Date.now() - 86400000)
      },
      {
        id: '4',
        type: 'achievement',
        title: '5 күн үздіксіз',
        description: '5 күн үздіксіз оқыды',
        points: 300,
        timestamp: new Date(Date.now() - 172800000)
      }
    ];

    res.json({
      success: true,
      activities
    });
  } catch (error) {
    console.error('❌ Ошибка при получении активностей:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Обновить баланс пользователя
exports.updateUserBalance = async (req, res) => {
  try {
    const { amount, action = 'add' } = req.body;
    const userId = req.params.id;

    const user = await User.findById(userId);

    if (!user) {
      return res.status(404).json({
        success: false,
        message: 'Пайдаланушы табылмады'
      });
    }

    let newBalance;
    switch (action) {
      case 'add':
        newBalance = user.balance + amount;
        break;
      case 'subtract':
        newBalance = user.balance - amount;
        break;
      case 'set':
        newBalance = amount;
        break;
      default:
        newBalance = user.balance + amount;
    }

    user.balance = newBalance;
    await user.save();

    res.json({
      success: true,
      message: `Баланс жаңартылды. Жаңа баланс: ${newBalance}`,
      user: {
        id: user._id,
        username: user.username,
        email: user.email,
        balance: user.balance
      }
    });
  } catch (error) {
    console.error('❌ Ошибка при обновлении баланса:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Обновить роль пользователя
exports.updateUserRole = async (req, res) => {
  try {
    const { role } = req.body;
    const userId = req.params.id;

    if (!['user', 'admin'].includes(role)) {
      return res.status(400).json({
        success: false,
        message: 'Рөл қате. Қолданылатын мәндер: user, admin'
      });
    }

    const user = await User.findById(userId);

    if (!user) {
      return res.status(404).json({
        success: false,
        message: 'Пайдаланушы табылмады'
      });
    }

    // Не позволяем менять роль самому себе
    if (user._id.toString() === req.user._id.toString()) {
      return res.status(400).json({
        success: false,
        message: 'Өз рөліңізді өзгерте алмайсыз'
      });
    }

    user.role = role;
    await user.save();

    res.json({
      success: true,
      message: `Пайдаланушы рөлі "${role}" деңгейіне өзгертілді`,
      user: {
        id: user._id,
        username: user.username,
        email: user.email,
        role: user.role
      }
    });
  } catch (error) {
    console.error('❌ Ошибка при обновлении роли:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Обновить пользователя (ЖАҢА)
exports.updateUser = async (req, res) => {
  try {
    const userId = req.params.id;
    const updates = req.body;

    const user = await User.findById(userId);

    if (!user) {
      return res.status(404).json({
        success: false,
        message: 'Пайдаланушы табылмады'
      });
    }

    // Өрістерді жаңарту
    Object.keys(updates).forEach(key => {
      if (key !== 'password' && key !== '_id') {
        user[key] = updates[key];
      }
    });

    await user.save();

    res.json({
      success: true,
      message: 'Пайдаланушы деректері сәтті жаңартылды',
      user: {
        id: user._id,
        username: user.username,
        email: user.email,
        role: user.role,
        balance: user.balance,
        isActive: user.isActive
      }
    });
  } catch (error) {
    console.error('❌ Ошибка при обновлении пользователя:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Блокировка/разблокировка пользователя
exports.toggleUserStatus = async (req, res) => {
  try {
    const userId = req.params.id;
    const { isActive } = req.body;

    const user = await User.findById(userId);

    if (!user) {
      return res.status(404).json({
        success: false,
        message: 'Пайдаланушы табылмады'
      });
    }

    // Не позволяем блокировать самому себе
    if (user._id.toString() === req.user._id.toString()) {
      return res.status(400).json({
        success: false,
        message: 'Өзіңізді блоктай алмайсыз'
      });
    }

    user.isActive = isActive;
    await user.save();

    res.json({
      success: true,
      message: `Пайдаланушы ${isActive ? 'блоктан шығарылды' : 'блокталды'}`,
      user: {
        id: user._id,
        username: user.username,
        email: user.email,
        isActive: user.isActive
      }
    });
  } catch (error) {
    console.error('❌ Ошибка при изменении статуса:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};


// exports.getStatistics = async (req, res) => {
//   try {
//     const totalUsers = await User.countDocuments();
//     const activeUsers = await User.countDocuments({ isActive: true });
//     const totalAdmins = await User.countDocuments({ role: 'admin' });
    
//     const newUsersToday = await User.countDocuments({
//       createdAt: { $gte: new Date(new Date().setHours(0, 0, 0, 0)) }
//     });

//     const totalBalance = await User.aggregate([
//       { $group: { _id: null, total: { $sum: '$balance' } } }
//     ]);

//     res.json({
//       success: true,
//       data: { // ← ИЗМЕНИТЕ С statistics НА data
//         totalUsers,
//         activeUsers,
//         newUsersToday,
//         totalAdmins,
//         totalBalance: totalBalance[0]?.total || 0,
//         // Добавьте остальные поля для совместимости с Flutter
//         totalTestsTaken: 1250,
//         totalGamesPlayed: 3200
//       }
//     });
//   } catch (error) {
//     console.error('❌ Ошибка при получении статистики:', error);
//     res.status(500).json({
//       success: false,
//       message: 'Сервер қатесі'
//     });
//   }
// };

// statistics контроллерін де түзету керек
exports.getStatistics = async (req, res) => {
  try {
    const totalUsers = await User.countDocuments();
    const activeUsers = await User.countDocuments({ isActive: true });
    const totalAdmins = await User.countDocuments({ role: 'admin' });
    
    const newUsersToday = await User.countDocuments({
      createdAt: { $gte: new Date(new Date().setHours(0, 0, 0, 0)) }
    });

    const totalBalance = await User.aggregate([
      { $group: { _id: null, total: { $sum: '$balance' } } }
    ]);

    res.json({
      success: true,
      data: {  // ← "data" деп қалдырыңыз
        totalUsers,
        activeUsers,
        newUsersToday,
        admins: totalAdmins,  // ← "admins" деп өзгерту
        totalBalance: totalBalance[0]?.total || 0
      }
    });
  } catch (error) {
    console.error('❌ getStatistics қатесі:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};


exports.getFullStatistics = async (req, res) => {
  try {
    const totalUsers = await User.countDocuments();
    const activeUsers = await User.countDocuments({ isActive: true });
    const newUsersToday = await User.countDocuments({
      createdAt: { $gte: new Date(new Date().setHours(0, 0, 0, 0)) }
    });
    const totalAdmins = await User.countDocuments({ role: 'admin' });
    
    const totalBalance = await User.aggregate([
      { $group: { _id: null, total: { $sum: '$balance' } } }
    ]);
    
    const platformStats = {
      webUsers: Math.floor(totalUsers * 0.6),
      androidUsers: Math.floor(totalUsers * 0.3),
      iosUsers: Math.floor(totalUsers * 0.08),
      otherUsers: Math.floor(totalUsers * 0.02)
    };
    
    const languageStats = {
      kazakhUsers: Math.floor(totalUsers * 0.7),
      russianUsers: Math.floor(totalUsers * 0.25),
      englishUsers: Math.floor(totalUsers * 0.05)
    };
    
    const weeklyGrowth = [
      { day: 'Дс', newUsers: 15, activeUsers: 120, testsTaken: 45 },
      { day: 'Сс', newUsers: 18, activeUsers: 135, testsTaken: 52 },
      { day: 'Ср', newUsers: 22, activeUsers: 142, testsTaken: 61 },
      { day: 'Бс', newUsers: 25, activeUsers: 155, testsTaken: 68 },
      { day: 'Жм', newUsers: 30, activeUsers: 168, testsTaken: 75 },
      { day: 'Сн', newUsers: 28, activeUsers: 160, testsTaken: 70 },
      { day: 'Жс', newUsers: 20, activeUsers: 145, testsTaken: 58 }
    ];
    
    res.json({
      success: true,
      data: { // ← ИЗМЕНИТЕ С statistics НА data
        totalUsers,
        activeUsers,
        newUsersToday,
        totalAdmins,
        totalBalance: totalBalance[0]?.total || 0,
        totalTestsTaken: 1250,
        totalGamesPlayed: 3200,
        platformStats,
        languageStats,
        weeklyGrowth
      }
    });
  } catch (error) {
    console.error('❌ Ошибка при получении полной статистики:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Получить айлық есеп (ЖАҢА)
exports.getMonthlyReport = async (req, res) => {
  try {
    const growthData = [
      { day: '1 апта', newUsers: 105, activeUsers: 850, testsTaken: 320, gamesPlayed: 450 },
      { day: '2 апта', newUsers: 120, activeUsers: 920, testsTaken: 380, gamesPlayed: 520 },
      { day: '3 апта', newUsers: 95, activeUsers: 880, testsTaken: 350, gamesPlayed: 480 },
      { day: '4 апта', newUsers: 130, activeUsers: 950, testsTaken: 410, gamesPlayed: 560 }
    ];
    
    res.json({
      success: true,
      growthData,
      summary: {
        totalNewUsers: 450,
        averageActiveUsers: 900,
        totalTests: 1460,
        totalGames: 2010,
        growthRate: '15.2%'
      }
    });
  } catch (error) {
    console.error('❌ Ошибка при получении отчета:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Получить администратор тапсырмалары (ЖАҢА)
exports.getAdminTasks = async (req, res) => {
  try {
    const tasks = [
      {
        id: '1',
        title: 'Жаңа пайдаланушыларды тексеру',
        description: 'Бүгін тіркелген 28 жаңа пайдаланушыны тексеру',
        priority: 'high',
        status: 'pending',
        dueDate: new Date(Date.now() + 86400000)
      },
      {
        id: '2',
        title: 'Апталық есепті дайындау',
        description: 'Апталық пайдаланушылар статистикасын құрастыру',
        priority: 'medium',
        status: 'in_progress',
        dueDate: new Date(Date.now() + 172800000)
      },
      {
        id: '3',
        title: 'Балансты тексеру',
        description: 'Пайдаланушы баланстарын тексеру және реттеу',
        priority: 'low',
        status: 'completed',
        dueDate: new Date(Date.now() - 86400000)
      },
      {
        id: '4',
        title: 'Резервтік көшірме жасау',
        description: 'Дерекқордың толық резервтік көшірмесін жасау',
        priority: 'high',
        status: 'pending',
        dueDate: new Date(Date.now() + 259200000)
      }
    ];
    
    res.json({
      success: true,
      tasks,
      totalTasks: 4,
      pendingTasks: 2,
      completedTasks: 1
    });
  } catch (error) {
    console.error('❌ Ошибка при получении задач:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};

// Получить жүйе ақпараты (ЖАҢА)
exports.getSystemInfo = async (req, res) => {
  try {
    const totalUsers = await User.countDocuments();
    
    const systemInfo = {
      version: '2.1.0',
      lastBackup: new Date(Date.now() - 86400000),
      totalStorage: '2.5 GB',
      usedStorage: '1.2 GB',
      freeStorage: '1.3 GB',
      uptime: '15 күн 6 сағат 32 минут',
      activeSessions: 42,
      serverLoad: '35%',
      databaseSize: '850 MB',
      totalUsers: totalUsers,
      apiRequests: 12450,
      averageResponseTime: '125ms'
    };
    
    res.json({
      success: true,
      ...systemInfo
    });
  } catch (error) {
    console.error('❌ Ошибка при получении системной информации:', error);
    res.status(500).json({
      success: false,
      message: 'Сервер қатесі'
    });
  }
};