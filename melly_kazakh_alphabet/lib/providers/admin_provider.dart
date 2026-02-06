// // lib/providers/admin_provider.dart
// import 'package:flutter/material.dart';
// import '../services/admin_service.dart';
// import '../models/user_model.dart';

// class AdminProvider with ChangeNotifier {
//   final AdminService _adminService = AdminService();
  
//   List<User> _users = [];
//   List<User> _filteredUsers = [];
//   Map<String, dynamic>? _statistics;
//   bool _isLoading = false;
//   String _searchQuery = '';
//   int _currentPage = 1;
//   int _totalPages = 1;
//   int _totalUsers = 0;
  
//   List<User> get users => _filteredUsers;
//   Map<String, dynamic>? get statistics => _statistics;
//   bool get isLoading => _isLoading;
//   int get totalPages => _totalPages;
//   int get totalUsers => _totalUsers;
//   int get currentPage => _currentPage;
  
//   // Загрузить всех пользователей
//   Future<void> loadUsers({int page = 1, String search = ''}) async {
//     try {
//       _isLoading = true;
//       notifyListeners();
      
//       final data = await _adminService.getAllUsers(
//         page: page,
//         search: search,
//       );
      
//       if (data['success'] == true) {
//         final usersList = data['users'] as List;
//         _users = usersList.map((user) => User.fromJson(user)).toList();
//         _filteredUsers = List.from(_users);
//         _totalPages = data['totalPages'] ?? 1;
//         _totalUsers = data['totalUsers'] ?? 0;
//         _currentPage = data['currentPage'] ?? 1;
//         _searchQuery = search;
//       }
//     } catch (e) {
//       print('❌ Ошибка при загрузке пользователей: $e');
//       rethrow;
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
  
//   // Поиск пользователей
//   Future<void> searchUsers(String query) async {
//     if (query.length < 2) {
//       _filteredUsers = List.from(_users);
//       notifyListeners();
//       return;
//     }
    
//     try {
//       final result = await _adminService.searchUsers(query);
//       _filteredUsers = result;
//       notifyListeners();
//     } catch (e) {
//       print('❌ Ошибка при поиске: $e');
//     }
//   }
  
//   // Загрузить статистику
//   Future<void> loadStatistics() async {
//     try {
//       _isLoading = true;
//       notifyListeners();
      
//       final data = await _adminService.getStatistics();
      
//       if (data['success'] == true) {
//         _statistics = data['statistics'];
//       }
//     } catch (e) {
//       print('❌ Ошибка при загрузке статистики: $e');
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
  
//   // Обновить баланс пользователя
//   Future<void> updateUserBalance(String userId, int amount, String action) async {
//     try {
//       final result = await _adminService.updateUserBalance(userId, amount, action);
      
//       if (result['success'] == true) {
//         // Обновляем пользователя в списке
//         final index = _users.indexWhere((user) => user.id == userId);
//         if (index != -1) {
//           final updatedUser = User.fromJson(result['user']);
//           _users[index] = updatedUser;
          
//           // Обновляем отфильтрованный список
//           final filteredIndex = _filteredUsers.indexWhere((user) => user.id == userId);
//           if (filteredIndex != -1) {
//             _filteredUsers[filteredIndex] = updatedUser;
//           }
          
//           notifyListeners();
//         }
//       }
//     } catch (e) {
//       print('❌ Ошибка при обновлении баланса: $e');
//       rethrow;
//     }
//   }
  
//   // Обновить роль пользователя
//   Future<void> updateUserRole(String userId, String role) async {
//     try {
//       final result = await _adminService.updateUserRole(userId, role);
      
//       if (result['success'] == true) {
//         final index = _users.indexWhere((user) => user.id == userId);
//         if (index != -1) {
//           _users[index] = _users[index].copyWith(role: role);
          
//           final filteredIndex = _filteredUsers.indexWhere((user) => user.id == userId);
//           if (filteredIndex != -1) {
//             _filteredUsers[filteredIndex] = _filteredUsers[filteredIndex].copyWith(role: role);
//           }
          
//           notifyListeners();
//         }
//       }
//     } catch (e) {
//       print('❌ Ошибка при обновлении роли: $e');
//       rethrow;
//     }
//   }
  
//   // Изменить статус пользователя
//   Future<void> toggleUserStatus(String userId, bool isActive) async {
//     try {
//       final result = await _adminService.toggleUserStatus(userId, isActive);
      
//       if (result['success'] == true) {
//         final index = _users.indexWhere((user) => user.id == userId);
//         if (index != -1) {
//           // Создаем нового пользователя с обновленным статусом
//           _users[index] = _users[index].copyWith(isActive: isActive);
          
//           final filteredIndex = _filteredUsers.indexWhere((user) => user.id == userId);
//           if (filteredIndex != -1) {
//             _filteredUsers[filteredIndex] = _filteredUsers[filteredIndex].copyWith(isActive: isActive);
//           }
          
//           notifyListeners();
//         }
//       }
//     } catch (e) {
//       print('❌ Ошибка при изменении статуса: $e');
//       rethrow;
//     }
//   }
  
//   // Очистить данные
//   void clearData() {
//     _users.clear();
//     _filteredUsers.clear();
//     _statistics = null;
//     _searchQuery = '';
//     _currentPage = 1;
//     _totalPages = 1;
//     _totalUsers = 0;
//     notifyListeners();
//   }
// }
import 'package:flutter/material.dart';
import '../services/admin_service.dart';
import '../models/user_model.dart';
import 'dart:convert';

class AdminProvider with ChangeNotifier {
  final AdminService _adminService = AdminService();
  
  List<User> _users = [];
  List<User> _filteredUsers = [];
  Map<String, dynamic>? _statistics;
  bool _isLoading = false;
  String _searchQuery = '';
  int _currentPage = 1;
  int _totalPages = 1;
  int _totalUsers = 0;
  
  List<User> get users => _filteredUsers;
  Map<String, dynamic>? get statistics => _statistics;
  bool get isLoading => _isLoading;
  int get totalPages => _totalPages;
  int get totalUsers => _totalUsers;
  int get currentPage => _currentPage;
  
  // Загрузить всех пользователей
  Future<void> loadUsers({int page = 1, String search = ''}) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final data = await _adminService.getAllUsers(
        page: page,
        search: search,
      );
      
      if (data['success'] == true) {
        final usersList = data['data'] as List? ?? [];
        _users = usersList.map((user) => User.fromJson(user)).toList();
        _filteredUsers = List.from(_users);
        _totalPages = data['pagination']?['pages'] ?? 1;
        _totalUsers = data['pagination']?['total'] ?? 0;
        _currentPage = data['pagination']?['page'] ?? 1;
        _searchQuery = search;
      }
    } catch (e) {
      print('❌ Ошибка при загрузке пользователей: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> searchUsers(String query) async {
  if (query.length < 2) {
    _filteredUsers = List.from(_users);
    notifyListeners();
    return;
  }

  try {
    // Теперь searchUsers возвращает List<User>, а не Map
    final List<User> searchResult = await _adminService.searchUsers(query);
    
    if (searchResult.isNotEmpty) {
      _filteredUsers = searchResult;
      notifyListeners();
    } else {
      // Если ничего не найдено
      _filteredUsers = List.from(_users);
      notifyListeners();
    }
  } catch (e) {
    print('❌ Ошибка при поиске: $e');
    _filteredUsers = List.from(_users);
    notifyListeners();
  }
}


  
  // Загрузить статистику
  Future<void> loadStatistics() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final data = await _adminService.getStatistics();
      
      if (data['success'] == true) {
        _statistics = data['data'];
      }
    } catch (e) {
      print('❌ Ошибка при загрузке статистики: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Обновить баланс пользователя
  Future<void> updateUserBalance(String userId, int amount, String action) async {
    try {
      final result = await _adminService.updateUserBalance(userId, amount, action);
      
      if (result['success'] == true) {
        final index = _users.indexWhere((user) => user.id == userId);
        if (index != -1) {
          final newBalance = result['newBalance'] ?? _users[index].balance;
          final updatedUser = _users[index].copyWith(balance: newBalance);
          _users[index] = updatedUser;
          
          final filteredIndex = _filteredUsers.indexWhere((user) => user.id == userId);
          if (filteredIndex != -1) {
            _filteredUsers[filteredIndex] = updatedUser;
          }
          
          notifyListeners();
        }
      }
    } catch (e) {
      print('❌ Ошибка при обновлении баланса: $e');
      rethrow;
    }
  }
  
  // Обновить роль пользователя
  Future<void> updateUserRole(String userId, String role) async {
    try {
      final result = await _adminService.updateUserRole(userId, role);
      
      if (result['success'] == true) {
        final index = _users.indexWhere((user) => user.id == userId);
        if (index != -1) {
          final updatedUser = _users[index].copyWith(role: role);
          _users[index] = updatedUser;
          
          final filteredIndex = _filteredUsers.indexWhere((user) => user.id == userId);
          if (filteredIndex != -1) {
            _filteredUsers[filteredIndex] = updatedUser;
          }
          
          notifyListeners();
        }
      }
    } catch (e) {
      print('❌ Ошибка при обновлении роли: $e');
      rethrow;
    }
  }
  
  // Изменить статус пользователя
  Future<void> toggleUserStatus(String userId, bool isActive) async {
    try {
      final result = await _adminService.toggleUserStatus(userId, isActive);
      
      if (result['success'] == true) {
        final index = _users.indexWhere((user) => user.id == userId);
        if (index != -1) {
          final updatedUser = _users[index].copyWith(isActive: isActive);
          _users[index] = updatedUser;
          
          final filteredIndex = _filteredUsers.indexWhere((user) => user.id == userId);
          if (filteredIndex != -1) {
            _filteredUsers[filteredIndex] = updatedUser;
          }
          
          notifyListeners();
        }
      }
    } catch (e) {
      print('❌ Ошибка при изменении статуса: $e');
      rethrow;
    }
  }
  
  // Очистить данные
  void clearData() {
    _users.clear();
    _filteredUsers.clear();
    _statistics = null;
    _searchQuery = '';
    _currentPage = 1;
    _totalPages = 1;
    _totalUsers = 0;
    notifyListeners();
  }
}