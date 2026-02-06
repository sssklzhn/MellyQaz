
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

// class AuthProvider with ChangeNotifier {
//   String? _token;
//   Map<String, dynamic>? _user;
//   final SharedPreferences prefs;
  
//   AuthProvider({required this.prefs}) {
//     print('🎯 AuthProvider конструктор шақырылды');
//     print('📱 Prefs instance hash: ${prefs.hashCode}');
//     _loadUserData();
//   }
  
//   String? get token => _token;
//   Map<String, dynamic>? get user => _user;
//   bool get isAuthenticated => _token != null;
  
//   // Проверка роли администратора
//   bool get isAdmin {
//     final role = _user?['role'];
//     print('🔍 isAdmin getter called. Role from _user: $role');
//     return role == 'admin';
//   }
  
//   Future<void> _loadUserData() async {
//     try {
//       print('🔄 AuthProvider: Жүктеу деректерін бастау...');
//       print('📊 Все ключи в SharedPreferences: ${prefs.getKeys()}');
      
//       // Токенді жүктеу
//       _token = prefs.getString('token');
//       print('🔑 Token from prefs: ${_token != null ? "EXISTS (${_token!.substring(0, _token!.length < 10 ? _token!.length : 10)}...)" : "NULL"}');
      
//       // Пользователь деректерін жүктеу
//       final userString = prefs.getString('user');
//       print('👤 User string from prefs exists: ${userString != null}');
      
//       if (userString != null) {
//         try {
//           _user = json.decode(userString);
//           print('✅ User decoded successfully');
//           print('   📝 ID: ${_user?['id']}');
//           print('   📝 Email: ${_user?['email']}');
//           print('   📝 Username: ${_user?['username']}');
//           print('   👑 Role: ${_user?['role']}');
//           print('   🎨 Theme: ${_user?['theme']}');
//           print('   🌐 Language: ${_user?['language']}');
//         } catch (e) {
//           print('❌ JSON декодтау қатесі: $e');
//           print('❌ Raw user string: $userString');
//         }
//       }
      
//       // Бөлек сақталған рөлді тексеру
//       final savedRole = prefs.getString('role');
//       print('💾 Saved role separately: $savedRole');
      
//       // Басқа барлық деректерді көрсету
//       print('📋 All user-related data in SharedPreferences:');
//       for (var key in prefs.getKeys()) {
//         if (key.contains('user') || key.contains('token') || key.contains('role') || key.contains('email')) {
//           final value = prefs.getString(key);
//           print('   $key: ${value != null ? (value.length > 30 ? "${value.substring(0, 30)}..." : value) : "NULL"}');
//         }
//       }
      
//       notifyListeners();
//       print('✅ AuthProvider: Жүктеу аяқталды. isAuthenticated: $isAuthenticated, isAdmin: $isAdmin');
//     } catch (e) {
//       print('❌ _loadUserData қатесі: $e');
//     }
//   }
  
//   Future<void> login(String email, String password) async {
//     try {
//       print('\n🔐 ======= LOGIN START =======');
//       print('📧 Email: $email');
//       print('🔑 Password: ${'*' * password.length}');
      
//       final response = await http.post(
//         Uri.parse('http://localhost:5000/api/auth/login'),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//         },
//         body: json.encode({
//           'email': email,
//           'password': password,
//         }),
//       );
      
//       print('📊 API жауап статусы: ${response.statusCode}');
//       print('📦 API жауап денесі: ${response.body}');
      
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
        
//         if (data['success'] == true) {
//           _token = data['token'];
//           _user = data['user'];
          
//           print('✅ API жауабы сәтті');
//           print('🔑 Token алдым: ${_token != null ? "YES (${_token!.substring(0, 10)}...)" : "NO"}');
//           print('👤 User алдым: $_user');
          
//           // SharedPreferences-ке сақтау
//           print('💾 SharedPreferences-ке сақтау...');
          
//           await prefs.setString('token', _token!);
//           print('   ✅ Token сақталды');
          
//           final userJson = json.encode(_user);
//           await prefs.setString('user', userJson);
//           print('   ✅ User сақталды (${userJson.length} символ)');
          
//           // Рөлді бөлек сақтау
//           if (_user?['role'] != null) {
//             await prefs.setString('role', _user!['role']);
//             print('   ✅ Role сақталды: ${_user!['role']}');
//           } else {
//             print('   ⚠️ Role жоқ, сақталмады');
//           }
          
//           // Email мен username сақтау
//           if (_user?['email'] != null) {
//             await prefs.setString('email', _user!['email']);
//           }
//           if (_user?['username'] != null) {
//             await prefs.setString('username', _user!['username']);
//           }
          
//           // Сақталғаннан кейін тексеру
//           print('📋 Сақталғаннан кейін тексеру:');
//           print('   🔑 Token сақталған ба: ${prefs.getString('token') != null}');
//           print('   👤 User сақталған ба: ${prefs.getString('user') != null}');
//           print('   👑 Role сақталған ба: ${prefs.getString('role')}');
          
//           notifyListeners();
//           print('✅ Кіру сәтті. Рөл: ${_user?['role'] ?? "user"}');
//           print('🔐 ======= LOGIN END =======\n');
//         } else {
//           print('❌ API қатесі: ${data['message']}');
//           throw Exception(data['message'] ?? 'Авторизация қатесі');
//         }
//       } else {
//         final errorData = json.decode(response.body);
//         print('❌ Сервер қатесі: ${response.statusCode}');
//         print('❌ Қате хабарламасы: ${errorData['message']}');
//         throw Exception(errorData['message'] ?? 'Сервер қатесі: ${response.statusCode}');
//       }
//     } catch (error) {
//       print('❌ Кіру кезіндегі қате: $error');
//       print('🔐 ======= LOGIN ERROR =======\n');
//       rethrow;
//     }
//   }
  
//   Future<void> register(String username, String email, String password, String theme) async {
//     try {
//       print('\n📝 ======= REGISTER START =======');
//       print('👤 Username: $username');
//       print('📧 Email: $email');
//       print('🎨 Theme: $theme');
      
//       final response = await http.post(
//         Uri.parse('http://localhost:5000/api/auth/register'),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//         },
//         body: json.encode({
//           'username': username,
//           'email': email,
//           'password': password,
//           'theme': theme,
//           'language': 'kazakh',
//         }),
//       );
      
//       print('📊 Регистрация API жауап статусы: ${response.statusCode}');
//       print('📦 Регистрация API жауап денесі: ${response.body}');
      
//       if (response.statusCode == 201) {
//         final data = json.decode(response.body);
        
//         if (data['success'] == true) {
//           _token = data['token'];
//           _user = data['user'];
          
//           print('✅ Регистрация API жауабы сәтті');
//           print('🔑 Token алдым: ${_token != null ? "YES" : "NO"}');
//           print('👤 User алдым: $_user');
          
//           // SharedPreferences-ке сақтау
//           await prefs.setString('token', _token!);
//           await prefs.setString('user', json.encode(_user));
          
//           // ТІРКЕЛУДЕ ДЕ РӨЛДІ САҚТАУ (МАҢЫЗДЫ!)
//           if (_user?['role'] != null) {
//             await prefs.setString('role', _user!['role']);
//             print('   ✅ Role сақталды: ${_user!['role']}');
//           } else {
//             // Егер рөл жоқ болса, әдепкі "user" рөлін сақтау
//             await prefs.setString('role', 'user');
//             print('   ⚠️ Role жоқ, әдепкі "user" сақталды');
//           }
          
//           notifyListeners();
//           print('✅ Тіркелу сәтті. Рөл: ${_user?['role'] ?? "user"}');
//           print('📝 ======= REGISTER END =======\n');
//         } else {
//           throw Exception(data['message'] ?? 'Тіркелу қатесі');
//         }
//       } else {
//         final errorData = json.decode(response.body);
//         throw Exception(errorData['message'] ?? 'Сервер қатесі: ${response.statusCode}');
//       }
//     } catch (error) {
//       print('❌ Тіркелу кезіндегі қате: $error');
//       print('📝 ======= REGISTER ERROR =======\n');
//       rethrow;
//     }
//   }
  
//   Future<void> logout() async {
//     print('\n🚪 ======= LOGOUT START =======');
//     print('📊 Logout алдындағы деректер:');
//     print('   🔑 Token: ${_token != null ? "EXISTS" : "NULL"}');
//     print('   👤 User: $_user');
//     print('   👑 Role: ${_user?['role']}');
    
//     // SharedPreferences-тен жою
//     await prefs.remove('token');
//     await prefs.remove('user');
//     await prefs.remove('role');
//     await prefs.remove('email');
//     await prefs.remove('username');
    
//     // Жадыдан жою
//     _token = null;
//     _user = null;
    
//     notifyListeners();
//     print('✅ Шығу сәтті. Барлық деректер жойылды');
//     print('📊 Logout соңындағы деректер:');
//     print('   🔑 Token: ${_token != null ? "EXISTS" : "NULL"}');
//     print('   👤 User: $_user');
//     print('🚪 ======= LOGOUT END =======\n');
//   }
  
//   // Метод для быстрой проверки роли
//   static Future<String?> getSavedRole() async {
//     final prefs = await SharedPreferences.getInstance();
//     final role = prefs.getString('role');
//     print('🔍 getSavedRole() called. Role from prefs: $role');
//     return role;
//   }
  
//   // Проверка токена
//   Future<bool> verifyToken() async {
//     print('\n🔍 ======= VERIFY TOKEN START =======');
//     print('🔑 Current token: ${_token != null ? "EXISTS" : "NULL"}');
    
//     if (_token == null) {
//       print('❌ Token жоқ, тексеру мүмкін емес');
//       print('🔍 ======= VERIFY TOKEN END =======\n');
//       return false;
//     }
    
//     try {
//       print('🔄 Токенді тексеру үшін серверге жіберу...');
//       final response = await http.post(
//         Uri.parse('http://localhost:5000/api/auth/verify'),
//         headers: {
//           'Authorization': 'Bearer $_token',
//         },
//       ).timeout(const Duration(seconds: 5));
      
//       print('📊 Токен тексеру жауабы: ${response.statusCode}');
//       print('📦 Токен тексеру денесі: ${response.body}');
      
//       final isValid = response.statusCode == 200;
//       print('✅ Токен жарамдылығы: $isValid');
//       print('🔍 ======= VERIFY TOKEN END =======\n');
      
//       return isValid;
//     } catch (e) {
//       print('❌ Токен тексеру қатесі: $e');
//       print('🔍 ======= VERIFY TOKEN END =======\n');
//       return false;
//     }
//   }
  
//   // DEBUG: Барлық деректерді көрсету әдісі
//   void debugPrintData() {
//     print('\n🔧 ======= DEBUG AUTH DATA =======');
//     print('🔑 _token: ${_token != null ? "EXISTS (${_token!.substring(0, _token!.length < 10 ? _token!.length : 10)}...)" : "NULL"}');
//     print('👤 _user: $_user');
//     print('🔐 isAuthenticated: $isAuthenticated');
//     print('👑 isAdmin: $isAdmin (role: ${_user?['role']})');
//     print('💾 SharedPreferences keys: ${prefs.getKeys()}');
//     print('🔧 ======= DEBUG END =======\n');
//   }
// }


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  String? _token;
  Map<String, dynamic>? _user;
  Map<String, dynamic> _userStats = {};
  final SharedPreferences prefs;
  
  AuthProvider({required this.prefs}) {
    print('🎯 AuthProvider конструктор шақырылды');
    _loadUserData();
  }
  
  String? get token => _token;
  Map<String, dynamic>? get user => _user;
  Map<String, dynamic> get userStats => _userStats;
  bool get isAuthenticated => _token != null;
  
  // Проверка роли администратора
  bool get isAdmin {
    final role = _user?['role'];
    return role == 'admin';
  }
  
  Future<void> _loadUserData() async {
    try {
      print('🔄 AuthProvider: Жүктеу деректерін бастау...');
      
      // Токенді жүктеу
      _token = prefs.getString('token');
      
      // Пользователь деректерін жүктеу
      final userString = prefs.getString('user');
      
      if (userString != null) {
        try {
          _user = json.decode(userString);
          print('✅ User decoded successfully');
          
          // Загружаем статистику пользователя
          await _loadUserStats();
        } catch (e) {
          print('❌ JSON декодтау қатесі: $e');
        }
      }
      
      notifyListeners();
      print('✅ AuthProvider: Жүктеу аяқталды. isAuthenticated: $isAuthenticated, isAdmin: $isAdmin');
    } catch (e) {
      print('❌ _loadUserData қатесі: $e');
    }
  }
  
  Future<void> _loadUserStats() async {
    try {
      if (_token == null || _user == null) {
        print('⚠️ Не могу загрузить статистику: пользователь не авторизован');
        return;
      }
      
      print('📊 Загрузка статистики пользователя...');
      
      // Пробуем загрузить с сервера
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/user/${_user!['id']}/stats'),
        headers: {
          'Authorization': 'Bearer $_token',
          'Accept': 'application/json',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _userStats = data['stats'] ?? {};
        print('✅ Статистика загружена с сервера');
      } else {
        // Если сервер не отвечает, создаем базовую статистику
        print('⚠️ Сервер не вернул статистику, создаем базовую');
        _createDefaultStats();
      }
      
    } catch (e) {
      print('❌ Ошибка загрузки статистики: $e');
      _createDefaultStats();
    }
  }
  
  void _createDefaultStats() {
    // Создаем базовую статистику на основе ID пользователя или времени
    final userId = _user?['id']?.toString() ?? 'default';
    final hash = userId.hashCode.abs();
    
    _userStats = {
      'alphabetLearned': hash % 43, // от 0 до 42 (всего букв)
      'testsCompleted': (hash % 20) + 5,
      'gamesPlayed': (hash % 30) + 10,
      'totalScore': (hash % 1000) + 100,
      'totalBalance': (hash % 5000) + 500,
      'unlockedAchievements': _generateAchievements(hash),
      'leaderboardPosition': (hash % 100) + 1,
      'lastActivity': DateTime.now().toIso8601String(),
      'streakDays': hash % 30,
      'totalTimeSpent': (hash % 1000) + 100,
    };
    
    print('✅ Создана базовая статистика');
  }
  
  List<String> _generateAchievements(int hash) {
    final achievements = [
      'beginner',          // Новичок
      'first_test',        // Первый тест
      'alphabet_master',   // Мастер алфавита
      'game_champion',     // Чемпион игр
      'fast_learner',      // Быстрый ученик
      'consistency_king',  // Король постоянства
      'score_master',      // Мастер очков
      'language_expert',   // Эксперт языка
    ];
    
    // Разблокируем первые несколько достижений на основе хэша
    final unlockedCount = hash % (achievements.length + 1);
    return achievements.sublist(0, unlockedCount);
  }
  
  // Метод для обновления статистики при выполнении действий
  Future<void> updateStats({
    int? alphabetLearned,
    int? testsCompleted,
    int? gamesPlayed,
    int? score,
    int? balance,
    String? achievement,
  }) async {
    if (_user == null || _token == null) return;
    
    try {
      // Обновляем локальные данные
      if (alphabetLearned != null) {
        _userStats['alphabetLearned'] = (_userStats['alphabetLearned'] ?? 0) + alphabetLearned;
      }
      if (testsCompleted != null) {
        _userStats['testsCompleted'] = (_userStats['testsCompleted'] ?? 0) + testsCompleted;
      }
      if (gamesPlayed != null) {
        _userStats['gamesPlayed'] = (_userStats['gamesPlayed'] ?? 0) + gamesPlayed;
      }
      if (score != null) {
        _userStats['totalScore'] = (_userStats['totalScore'] ?? 0) + score;
      }
      if (balance != null) {
        _userStats['totalBalance'] = (_userStats['totalBalance'] ?? 0) + balance;
      }
      if (achievement != null) {
        final achievements = List<String>.from(_userStats['unlockedAchievements'] ?? []);
        if (!achievements.contains(achievement)) {
          achievements.add(achievement);
          _userStats['unlockedAchievements'] = achievements;
        }
      }
      
      _userStats['lastActivity'] = DateTime.now().toIso8601String();
      
      // Отправляем на сервер
      await http.put(
        Uri.parse('http://localhost:5000/api/user/${_user!['id']}/stats'),
        headers: {
          'Authorization': 'Bearer $_token',
          'Content-Type': 'application/json',
        },
        body: json.encode({'stats': _userStats}),
      );
      
      notifyListeners();
      print('✅ Статистика обновлена');
      
    } catch (e) {
      print('❌ Ошибка обновления статистики: $e');
    }
  }
  
  // Метод для симуляции активности (для тестирования)
  void simulateActivity() {
    if (_user == null) return;
    
    final random = DateTime.now().millisecond;
    final alphabetToAdd = random % 3;
    final testsToAdd = random % 2;
    final gamesToAdd = random % 2;
    final scoreToAdd = random % 50 + 10;
    final balanceToAdd = random % 20 + 5;
    
    if (alphabetToAdd > 0) {
      _userStats['alphabetLearned'] = (_userStats['alphabetLearned'] ?? 0) + alphabetToAdd;
    }
    if (testsToAdd > 0) {
      _userStats['testsCompleted'] = (_userStats['testsCompleted'] ?? 0) + testsToAdd;
    }
    if (gamesToAdd > 0) {
      _userStats['gamesPlayed'] = (_userStats['gamesPlayed'] ?? 0) + gamesToAdd;
    }
    
    _userStats['totalScore'] = (_userStats['totalScore'] ?? 0) + scoreToAdd;
    _userStats['totalBalance'] = (_userStats['totalBalance'] ?? 0) + balanceToAdd;
    
    // Проверяем достижения
    final alphabetLearned = _userStats['alphabetLearned'] ?? 0;
    final testsCompleted = _userStats['testsCompleted'] ?? 0;
    final gamesPlayed = _userStats['gamesPlayed'] ?? 0;
    
    final achievements = List<String>.from(_userStats['unlockedAchievements'] ?? []);
    
    if (alphabetLearned >= 10 && !achievements.contains('alphabet_master')) {
      achievements.add('alphabet_master');
    }
    if (testsCompleted >= 5 && !achievements.contains('first_test')) {
      achievements.add('first_test');
    }
    if (gamesPlayed >= 10 && !achievements.contains('game_champion')) {
      achievements.add('game_champion');
    }
    
    _userStats['unlockedAchievements'] = achievements;
    _userStats['lastActivity'] = DateTime.now().toIso8601String();
    
    notifyListeners();
    print('🎮 Активность симулирована');
  }
  
  Future<void> login(String email, String password) async {
    try {
      print('\n🔐 ======= LOGIN START =======');
      
      final response = await http.post(
        Uri.parse('http://localhost:5000/api/auth/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'email': email,
          'password': password,
        }),
      );
      
      print('📊 API жауап статусы: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['success'] == true) {
          _token = data['token'];
          _user = data['user'];
          
          // SharedPreferences-ке сақтау
          await prefs.setString('token', _token!);
          await prefs.setString('user', json.encode(_user));
          
          if (_user?['role'] != null) {
            await prefs.setString('role', _user!['role']);
          }
          
          // Загружаем статистику после логина
          await _loadUserStats();
          
          notifyListeners();
          print('✅ Кіру сәтті. Рөл: ${_user?['role'] ?? "user"}');
          print('🔐 ======= LOGIN END =======\n');
        } else {
          throw Exception(data['message'] ?? 'Авторизация қатесі');
        }
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Сервер қатесі: ${response.statusCode}');
      }
    } catch (error) {
      print('❌ Кіру кезіндегі қате: $error');
      print('🔐 ======= LOGIN ERROR =======\n');
      rethrow;
    }
  }
  
  Future<void> register(String username, String email, String password, String theme) async {
    try {
      print('\n📝 ======= REGISTER START =======');
      
      final response = await http.post(
        Uri.parse('http://localhost:5000/api/auth/register'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'username': username,
          'email': email,
          'password': password,
          'theme': theme,
          'language': 'kazakh',
        }),
      );
      
      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        
        if (data['success'] == true) {
          _token = data['token'];
          _user = data['user'];
          
          await prefs.setString('token', _token!);
          await prefs.setString('user', json.encode(_user));
          
          if (_user?['role'] != null) {
            await prefs.setString('role', _user!['role']);
          } else {
            await prefs.setString('role', 'user');
          }
          
          // Создаем начальную статистику для нового пользователя
          _createDefaultStats();
          
          notifyListeners();
          print('✅ Тіркелу сәтті. Рөл: ${_user?['role'] ?? "user"}');
          print('📝 ======= REGISTER END =======\n');
        } else {
          throw Exception(data['message'] ?? 'Тіркелу қатесі');
        }
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Сервер қатесі: ${response.statusCode}');
      }
    } catch (error) {
      print('❌ Тіркелу кезіндегі қате: $error');
      print('📝 ======= REGISTER ERROR =======\n');
      rethrow;
    }
  }
  
  Future<void> logout() async {
    print('\n🚪 ======= LOGOUT START =======');
    
    await prefs.remove('token');
    await prefs.remove('user');
    await prefs.remove('role');
    await prefs.remove('email');
    await prefs.remove('username');
    
    _token = null;
    _user = null;
    _userStats = {};
    
    notifyListeners();
    print('✅ Шығу сәтті. Барлық деректер жойылды');
    print('🚪 ======= LOGOUT END =======\n');
  }
  

Future<bool> verifyToken() async {
    print('\n🔍 ======= VERIFY TOKEN START =======');
    print('🔑 Current token: ${_token != null ? "EXISTS" : "NULL"}');
    
    if (_token == null) {
      print('❌ Token жоқ, тексеру мүмкін емес');
      print('🔍 ======= VERIFY TOKEN END =======\n');
      return false;
    }
    
    try {
      print('🔄 Токенді тексеру үшін серверге жіберу...');
      final response = await http.post(
        Uri.parse('http://localhost:5000/api/auth/verify'),
        headers: {
          'Authorization': 'Bearer $_token',
        },
      ).timeout(const Duration(seconds: 5));
      
      print('📊 Токен тексеру жауабы: ${response.statusCode}');
      print('📦 Токен тексеру денесі: ${response.body}');
      
      final isValid = response.statusCode == 200;
      print('✅ Токен жарамдылығы: $isValid');
      print('🔍 ======= VERIFY TOKEN END =======\n');
      
      return isValid;
    } catch (e) {
      print('❌ Токен тексеру қатесі: $e');
      print('🔍 ======= VERIFY TOKEN END =======\n');
      return false;
    }
  }
  // DEBUG метод для просмотра данных
  void debugPrintData() {
    print('\n🔧 ======= DEBUG AUTH DATA =======');
    print('🔑 _token: ${_token != null ? "EXISTS" : "NULL"}');
    print('👤 _user: $_user');
    print('📊 _userStats: $_userStats');
    print('🔐 isAuthenticated: $isAuthenticated');
    print('👑 isAdmin: $isAdmin');
    print('🔧 ======= DEBUG END =======\n');
  }
}
