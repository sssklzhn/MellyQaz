// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class ApiService {
//   static const String baseUrl = 'http://localhost:5000/api';
  
//   static Future<List<dynamic>> getAlphabet(String language) async {
//     final response = await http.get(Uri.parse('$baseUrl/alphabet/$language'));
    
//     if (response.statusCode == 200) {
//       return json.decode(response.body);
//     } else {
//       throw Exception('Failed to load alphabet');
//     }
//   }
  
//   static Future<List<dynamic>> getTests(String language) async {
//     final response = await http.get(Uri.parse('$baseUrl/tests/$language'));
    
//     if (response.statusCode == 200) {
//       return json.decode(response.body);
//     } else {
//       throw Exception('Failed to load tests');
//     }
//   }
  
//   static Future<Map<String, dynamic>> getProfile(String userId) async {
//     final response = await http.get(Uri.parse('$baseUrl/profile/$userId'));
    
//     if (response.statusCode == 200) {
//       return json.decode(response.body);
//     } else {
//       throw Exception('Failed to load profile');
//     }
//   }
  
//   static Future<List<dynamic>> getLeaderboard(String language) async {
//     final response = await http.get(Uri.parse('$baseUrl/profile/leaderboard/$language'));
    
//     if (response.statusCode == 200) {
//       return json.decode(response.body);
//     } else {
//       throw Exception('Failed to load leaderboard');
//     }
//   }
//    Future<Map<String, dynamic>> getTestById(String testId) async {
//     try {
//       final response = await http.get(
//         Uri.parse('$baseUrl/api/tests/$testId'),
//         headers: await _getHeaders(),
//       );

//       if (response.statusCode == 200) {
//         return json.decode(response.body);
//       } else {
//         throw Exception('Не удалось загрузить тест: ${response.statusCode}');
//       }
//     } catch (e) {
//       throw Exception('Ошибка сети: $e');
//     }
//   }

//   Future<Map<String, dynamic>> getGameById(String gameId) async {
//     try {
//       final response = await http.get(
//         Uri.parse('$baseUrl/api/games/$gameId'),
//         headers: await _getHeaders(),
//       );

//       if (response.statusCode == 200) {
//         return json.decode(response.body);
//       } else {
//         throw Exception('Не удалось загрузить игру: ${response.statusCode}');
//       }
//     } catch (e) {
//       throw Exception('Ошибка сети: $e');
//     }
//   }

// }



import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:5000/api';
  
  // Метод для получения заголовков
  Future<Map<String, String>> _getHeaders() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      
      final headers = <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      };
      
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
      
      return headers;
    } catch (e) {
      return {'Content-Type': 'application/json; charset=UTF-8'};
    }
  }
  
  // ============== АВТОРИЗАЦИЯ ==============
  
  // Регистрация пользователя
  Future<Map<String, dynamic>> register({
    required String username,
    required String email,
    required String password,
    String theme = 'unisex',
    String language = 'kazakh',
  }) async {
    try {
      print('🔄 Отправка регистрации на $baseUrl/auth/register');
      
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        },
        body: json.encode({
          'username': username,
          'email': email,
          'password': password,
          'theme': theme,
          'language': language,
        }),
      ).timeout(Duration(seconds: 10));
      
      print('📊 Статус: ${response.statusCode}');
      print('📦 Тело: ${response.body}');
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        // Сохраняем токен если есть
        if (data['token'] != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', data['token']);
          if (data['user'] != null && data['user']['id'] != null) {
            await prefs.setString('userId', data['user']['id'].toString());
            await prefs.setString('username', data['user']['username'] ?? username);
            await prefs.setString('email', data['user']['email'] ?? email);
          }
        }
        
        return data;
      } else {
        final errorBody = response.body.isNotEmpty 
            ? json.decode(response.body)
            : {'message': 'Ошибка ${response.statusCode}'};
        throw Exception(errorBody['message'] ?? 'Ошибка регистрации');
      }
    } catch (e) {
      print('❌ Ошибка регистрации: $e');
      rethrow;
    }
  }
  
  // Авторизация пользователя
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      print('🔄 Отправка авторизации на $baseUrl/auth/login');
      
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        },
        body: json.encode({
          'email': email,
          'password': password,
        }),
      ).timeout(Duration(seconds: 10));
      
      print('📊 Статус: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        // Сохраняем токен если есть
        if (data['token'] != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', data['token']);
          if (data['user'] != null && data['user']['id'] != null) {
            await prefs.setString('userId', data['user']['id'].toString());
            await prefs.setString('username', data['user']['username'] ?? '');
            await prefs.setString('email', data['user']['email'] ?? email);
          }
        }
        
        return data;
      } else {
        final errorBody = response.body.isNotEmpty 
            ? json.decode(response.body)
            : {'message': 'Ошибка ${response.statusCode}'};
        throw Exception(errorBody['message'] ?? 'Ошибка авторизации');
      }
    } catch (e) {
      print('❌ Ошибка авторизации: $e');
      rethrow;
    }
  }
  
  // Выход из системы
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('userId');
    await prefs.remove('username');
    await prefs.remove('email');
  }
  
  // Проверка токена
  Future<bool> verifyToken() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/verify'),
        headers: await _getHeaders(),
      ).timeout(Duration(seconds: 5));
      
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
  
  // Получение текущего пользователя
  Future<Map<String, dynamic>?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    
    if (token == null) return null;
    
    return {
      'id': prefs.getString('userId'),
      'username': prefs.getString('username'),
      'email': prefs.getString('email'),
      'token': token,
    };
  }
  
  // ============== АЛФАВИТ ==============
  
  // Получить алфавит по языку
  static Future<List<dynamic>> getAlphabet(String language) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/alphabet/$language'),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось загрузить алфавит: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // ============== ТЕСТЫ ==============
  
  // Получить все тесты по языку
  static Future<List<dynamic>> getTests(String language) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tests/$language'),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось загрузить тесты: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // Получить тест по ID
  Future<Map<String, dynamic>> getTestById(String testId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tests/$testId'),
        headers: await _getHeaders(),
      ).timeout(Duration(seconds: 10));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else if (response.statusCode == 404) {
        throw Exception('Тест не найден');
      } else {
        throw Exception('Не удалось загрузить тест: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // Получить все тесты
  static Future<List<dynamic>> getAllTests() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tests'),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось загрузить все тесты: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // ============== ИГРЫ ==============
  
  // Получить все игры по языку
  static Future<List<dynamic>> getGames(String language) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/games/$language'),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось загрузить игры: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // Получить игру по ID
  Future<Map<String, dynamic>> getGameById(String gameId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/games/$gameId'),
        headers: await _getHeaders(),
      ).timeout(Duration(seconds: 10));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else if (response.statusCode == 404) {
        throw Exception('Игра не найдена');
      } else {
        throw Exception('Не удалось загрузить игру: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // Получить все игры
  static Future<List<dynamic>> getAllGames() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/games'),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось загрузить все игры: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // ============== ПРОФИЛЬ ==============
  
  // Получить профиль пользователя
  Future<Map<String, dynamic>> getProfile(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/profile/$userId'),
        headers: await _getHeaders(),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось загрузить профиль: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // Обновить профиль
  Future<Map<String, dynamic>> updateProfile(
    String userId, 
    Map<String, dynamic> data
  ) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/profile/$userId'),
        headers: await _getHeaders(),
        body: json.encode(data),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось обновить профиль: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // ============== РЕЙТИНГ ==============
  
  // Получить таблицу лидеров
  Future<List<dynamic>> getLeaderboard(String language) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/leaderboard/$language'),
        headers: await _getHeaders(),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Не удалось загрузить рейтинг: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка сети: $e');
    }
  }
  
  // ============== ВСПОМОГАТЕЛЬНЫЕ ==============
  
  // Проверка соединения
  static Future<bool> checkConnection() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl.replaceAll('/api', '')),
      ).timeout(Duration(seconds: 5));
      
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}