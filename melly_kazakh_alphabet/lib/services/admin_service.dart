// // lib/services/admin_service.dart
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import '../models/user_model.dart';

// class AdminService {
//   static const String baseUrl = 'http://localhost:5000/api/admin';
  
//   // Получение заголовков с токеном
//   Future<Map<String, String>> _getHeaders() async {
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('token');
    
//     final headers = <String, String>{
//       'Content-Type': 'application/json; charset=UTF-8',
//     };
    
//     if (token != null) {
//       headers['Authorization'] = 'Bearer $token';
//     }
    
//     return headers;
//   }
  
//   // Проверка прав администратора
//   Future<bool> checkAdminAccess() async {
//     try {
//       final response = await http.get(
//         Uri.parse('$baseUrl/test'),
//         headers: await _getHeaders(),
//       ).timeout(const Duration(seconds: 10));
      
//       return response.statusCode == 200;
//     } catch (e) {
//       return false;
//     }
//   }
  
//   // Получить всех пользователей
//   Future<Map<String, dynamic>> getAllUsers({
//     int page = 1,
//     int limit = 20,
//     String search = '',
//   }) async {
//     try {
//       final query = {
//         'page': page.toString(),
//         'limit': limit.toString(),
//         if (search.isNotEmpty) 'search': search,
//       };
      
//       final uri = Uri.parse('$baseUrl/users').replace(queryParameters: query);
      
//       final response = await http.get(
//         uri,
//         headers: await _getHeaders(),
//       ).timeout(const Duration(seconds: 10));
      
//       if (response.statusCode == 200) {
//         return json.decode(response.body);
//       } else {
//         throw Exception('Ошибка: ${response.statusCode}');
//       }
//     } catch (e) {
//       throw Exception('Не удалось загрузить пользователей: $e');
//     }
//   }
  
//   // Поиск пользователей
//   Future<List<User>> searchUsers(String query) async {
//     try {
//       final response = await http.get(
//         Uri.parse('$baseUrl/users/search').replace(
//           queryParameters: {'query': query},
//         ),
//         headers: await _getHeaders(),
//       ).timeout(const Duration(seconds: 5));
      
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         if (data['success'] == true) {
//           final users = data['users'] as List;
//           return users.map((user) => User.fromJson(user)).toList();
//         }
//       }
//       return [];
//     } catch (e) {
//       return [];
//     }
//   }
  
//   // Получить детали пользователя
//   Future<User> getUserDetails(String userId) async {
//     try {
//       final response = await http.get(
//         Uri.parse('$baseUrl/users/$userId'),
//         headers: await _getHeaders(),
//       ).timeout(const Duration(seconds: 10));
      
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         if (data['success'] == true) {
//           return User.fromJson(data['user']);
//         }
//       }
//       throw Exception('Не удалось загрузить данные пользователя');
//     } catch (e) {
//       throw Exception('Ошибка: $e');
//     }
//   }
  
//   // Обновить баланс пользователя
//   Future<Map<String, dynamic>> updateUserBalance(
//     String userId, 
//     int amount, 
//     String action
//   ) async {
//     try {
//       final response = await http.patch(
//         Uri.parse('$baseUrl/users/$userId/balance'),
//         headers: await _getHeaders(),
//         body: json.encode({
//           'amount': amount,
//           'action': action, // 'add', 'subtract', 'set'
//         }),
//       ).timeout(const Duration(seconds: 10));
      
//       return json.decode(response.body);
//     } catch (e) {
//       throw Exception('Не удалось обновить баланс: $e');
//     }
//   }
  
//   // Обновить роль пользователя
//   Future<Map<String, dynamic>> updateUserRole(
//     String userId, 
//     String role
//   ) async {
//     try {
//       final response = await http.patch(
//         Uri.parse('$baseUrl/users/$userId/role'),
//         headers: await _getHeaders(),
//         body: json.encode({'role': role}),
//       ).timeout(const Duration(seconds: 10));
      
//       return json.decode(response.body);
//     } catch (e) {
//       throw Exception('Не удалось обновить роль: $e');
//     }
//   }
  
//   // Изменить статус пользователя (блокировка/разблокировка)
//   Future<Map<String, dynamic>> toggleUserStatus(
//     String userId, 
//     bool isActive
//   ) async {
//     try {
//       final response = await http.patch(
//         Uri.parse('$baseUrl/users/$userId/status'),
//         headers: await _getHeaders(),
//         body: json.encode({'isActive': isActive}),
//       ).timeout(const Duration(seconds: 10));
      
//       return json.decode(response.body);
//     } catch (e) {
//       throw Exception('Не удалось изменить статус: $e');
//     }
//   }
  
//   // Получить статистику
//   Future<Map<String, dynamic>> getStatistics() async {
//     try {
//       final response = await http.get(
//         Uri.parse('$baseUrl/statistics'),
//         headers: await _getHeaders(),
//       ).timeout(const Duration(seconds: 10));
      
//       if (response.statusCode == 200) {
//         return json.decode(response.body);
//       } else {
//         throw Exception('Ошибка: ${response.statusCode}');
//       }
//     } catch (e) {
//       throw Exception('Не удалось загрузить статистику: $e');
//     }
//   }
// }
// lib/services/admin_service.dart - ЖАҢАРТЫЛҒАН
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/admin_stats_model.dart';

class AdminService {
  static const String baseUrl = 'http://localhost:5000/api/admin';
  
  // ============ ЖАНА МЕТОДТАР ============
  
  // Толық статистика алу
  // Future<AdminStatistics> getFullStatistics() async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse('$baseUrl/statistics/full'),
  //       headers: await _getHeaders(),
  //     ).timeout(const Duration(seconds: 15));
      
  //     if (response.statusCode == 200) {
  //       final data = json.decode(response.body);
  //       if (data['success'] == true) {
  //         return AdminStatistics.fromJson(data['statistics']);
  //       }
  //     }
  //     throw Exception('Статистиканы алу мүмкін емес');
  //   } catch (e) {
  //     throw Exception('Қате: $e');
  //   }
  // }
  
  // // Пайдаланушының толық деректерін алу
  // Future<User> getUserFullDetails(String userId) async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse('$baseUrl/users/$userId/full'),
  //       headers: await _getHeaders(),
  //     ).timeout(const Duration(seconds: 10));
      
  //     if (response.statusCode == 200) {
  //       final data = json.decode(response.body);
  //       if (data['success'] == true) {
  //         return User.fromJson(data['user']);
  //       }
  //     }
  //     throw Exception('Пайдаланушы деректерін алу мүмкін емес');
  //   } catch (e) {
  //     throw Exception('Қате: $e');
  //   }
  // }
  
  // // Пайдаланушының соңғы әрекеттерін алу
  // Future<List<AdminActivity>> getUserActivities(String userId) async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse('$baseUrl/users/$userId/activities'),
  //       headers: await _getHeaders(),
  //     ).timeout(const Duration(seconds: 10));
      
  //     if (response.statusCode == 200) {
  //       final data = json.decode(response.body);
  //       if (data['success'] == true) {
  //         final activities = data['activities'] as List;
  //         return activities.map((a) => AdminActivity.fromJson(a)).toList();
  //       }
  //     }
  //     return [];
  //   } catch (e) {
  //     return [];
  //   }
  // }
  
  // // Пайдаланушыны жаңарту
  // Future<Map<String, dynamic>> updateUser(String userId, Map<String, dynamic> updates) async {
  //   try {
  //     final response = await http.put(
  //       Uri.parse('$baseUrl/users/$userId'),
  //       headers: await _getHeaders(),
  //       body: json.encode(updates),
  //     ).timeout(const Duration(seconds: 10));
      
  //     return json.decode(response.body);
  //   } catch (e) {
  //     throw Exception('Жаңарту мүмкін емес: $e');
  //   }
  // }
  
  // // Айлық есептік жазбаны алу
  // Future<List<GrowthData>> getMonthlyReport() async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse('$baseUrl/reports/monthly'),
  //       headers: await _getHeaders(),
  //     ).timeout(const Duration(seconds: 10));
      
  //     if (response.statusCode == 200) {
  //       final data = json.decode(response.body);
  //       if (data['success'] == true) {
  //         final growth = data['growthData'] as List;
  //         return growth.map((g) => GrowthData.fromJson(g)).toList();
  //       }
  //     }
  //     return [];
  //   } catch (e) {
  //     return [];
  //   }
  // }
    Future<AdminStatistics> getFullStatistics() async {
  try {
    final response = await http
        .get(
          Uri.parse('$baseUrl/statistics/full'),
          headers: await _getHeaders(),
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('HTTP error: ${response.statusCode}');
    }

    final Map<String, dynamic> data = json.decode(response.body);

    if (data['success'] == true &&
        data['statistics'] is Map<String, dynamic>) {
      return AdminStatistics.fromJson(
        data['statistics'] as Map<String, dynamic>,
      );
    }

    throw Exception('Statistics JSON дұрыс емес');
  } catch (e) {
    throw Exception('Қате (getFullStatistics): $e');
  }
}
Future<User> getUserFullDetails(String userId) async {
  try {
    final response = await http
        .get(
          Uri.parse('$baseUrl/users/$userId/full'),
          headers: await _getHeaders(),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('HTTP error: ${response.statusCode}');
    }

    final Map<String, dynamic> data = json.decode(response.body);

    if (data['success'] == true &&
        data['user'] is Map<String, dynamic>) {
      return User.fromJson(
        data['user'] as Map<String, dynamic>,
      );
    }

    throw Exception('User JSON дұрыс емес');
  } catch (e) {
    throw Exception('Қате (getUserFullDetails): $e');
  }
}
Future<List<AdminActivity>> getUserActivities(String userId) async {
  try {
    final response = await http
        .get(
          Uri.parse('$baseUrl/users/$userId/activities'),
          headers: await _getHeaders(),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) return [];

    final Map<String, dynamic> data = json.decode(response.body);

    if (data['success'] == true && data['activities'] is List) {
      final List list = data['activities'];

      return list
          .whereType<Map<String, dynamic>>()
          .map((a) => AdminActivity.fromJson(a))
          .toList();
    }

    return [];
  } catch (e) {
    return [];
  }
}

  // Тапсырмаларды алу
  Future<List<Map<String, dynamic>>> getAdminTasks() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tasks'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['tasks'] ?? [];
      }
      return [];
    } catch (e) {
      return [];
    }
  }
  
  // Жүйелік ақпаратты алу
  Future<Map<String, dynamic>> getSystemInfo() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/system/info'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return {};
    } catch (e) {
      return {};
    }
  }
  
  // Әдепкі методтар (ескі)
  Future<Map<String, String>> _getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    
    final headers = <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    };
    
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    
    return headers;
  }
  
  Future<bool> checkAdminAccess() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/test'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 10));
      
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
  
  Future<Map<String, dynamic>> getAllUsers({
    int page = 1,
    int limit = 20,
    String search = '',
  }) async {
    try {
      final query = {
        'page': page.toString(),
        'limit': limit.toString(),
        if (search.isNotEmpty) 'search': search,
      };
      
      final uri = Uri.parse('$baseUrl/users').replace(queryParameters: query);
      
      final response = await http.get(
        uri,
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Ошибка: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Не удалось загрузить пользователей: $e');
    }
  }
  
  Future<List<User>> searchUsers(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/search').replace(
          queryParameters: {'query': query},
        ),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 5));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final users = data['users'] as List;
          return users.map((user) => User.fromJson(user)).toList();
        }
      }
      return [];
    } catch (e) {
      return [];
    }
  }
  
  Future<Map<String, dynamic>> updateUserBalance(
    String userId, 
    int amount, 
    String action
  ) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/users/$userId/balance'),
        headers: await _getHeaders(),
        body: json.encode({
          'amount': amount,
          'action': action,
        }),
      ).timeout(const Duration(seconds: 10));
      
      return json.decode(response.body);
    } catch (e) {
      throw Exception('Не удалось обновить баланс: $e');
    }
  }
  
  Future<Map<String, dynamic>> updateUserRole(
    String userId, 
    String role
  ) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/users/$userId/role'),
        headers: await _getHeaders(),
        body: json.encode({'role': role}),
      ).timeout(const Duration(seconds: 10));
      
      return json.decode(response.body);
    } catch (e) {
      throw Exception('Не удалось обновить роль: $e');
    }
  }
  
  Future<Map<String, dynamic>> toggleUserStatus(
    String userId, 
    bool isActive
  ) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/users/$userId/status'),
        headers: await _getHeaders(),
        body: json.encode({'isActive': isActive}),
      ).timeout(const Duration(seconds: 10));
      
      return json.decode(response.body);
    } catch (e) {
      throw Exception('Не удалось изменить статус: $e');
    }
  }
  
  Future<Map<String, dynamic>> getStatistics() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/statistics'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Ошибка: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Не удалось загрузить статистику: $e');
    }
  }
}