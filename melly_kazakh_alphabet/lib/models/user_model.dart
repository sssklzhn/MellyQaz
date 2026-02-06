// // lib/models/user_model.dart
// class User {
//   final String id;
//   final String username;
//   final String email;
//   final String role; // 'user' или 'admin'
//   final String language;
//   final String theme;
//   final int balance;
//   final bool isActive;
//   final Map<String, dynamic> profileProgress; // ИСПРАВЛЕНО: было progress
//   final DateTime createdAt;
//   final DateTime lastLogin;

//   User({
//     required this.id,
//     required this.username,
//     required this.email,
//     required this.role,
//     required this.language,
//     required this.theme,
//     required this.balance,
//     required this.isActive,
//     required this.profileProgress,
//     required this.createdAt,
//     required this.lastLogin,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['_id'] ?? json['id'] ?? '',
//       username: json['username'] ?? '',
//       email: json['email'] ?? '',
//       role: json['role'] ?? 'user',
//       language: json['language'] ?? 'kazakh',
//       theme: json['theme'] ?? 'unisex',
//       balance: json['balance'] ?? 0,
//       isActive: json['isActive'] ?? true,
//       profileProgress: json['profileProgress'] is Map
//           ? Map<String, dynamic>.from(json['profileProgress'])
//           : {
//               'alphabetLearned': 0,
//               'testsCompleted': 0,
//               'gamesPlayed': 0,
//               'totalScore': 0,
//             },
//       createdAt: json['createdAt'] != null
//           ? DateTime.parse(json['createdAt'])
//           : DateTime.now(),
//       lastLogin: json['lastLogin'] != null
//           ? DateTime.parse(json['lastLogin'])
//           : DateTime.now(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'username': username,
//       'email': email,
//       'role': role,
//       'balance': balance,
//       'isActive': isActive,
//       'createdAt': createdAt.toIso8601String(),
//     };
//   }

//   User copyWith({
//     String? id,
//     String? username,
//     String? email,
//     String? role,
//     String? language,
//     String? theme,
//     int? balance,
//     bool? isActive,
//     Map<String, dynamic>? profileProgress,
//     DateTime? createdAt,
//     DateTime? lastLogin,
//   }) {
//     return User(
//       id: id ?? this.id,
//       username: username ?? this.username,
//       email: email ?? this.email,
//       role: role ?? this.role,
//       language: language ?? this.language,
//       theme: theme ?? this.theme,
//       balance: balance ?? this.balance,
//       isActive: isActive ?? this.isActive,
//       profileProgress: profileProgress ?? this.profileProgress,
//       createdAt: createdAt ?? this.createdAt,
//       lastLogin: lastLogin ?? this.lastLogin,
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'activity_model.dart'; // Добавьте этот импорт

class User {
  final String id;
  final String username;
  final String email;
  final String role;
  final String language;
  final String theme;
  final int balance;
  final bool isActive;
  final UserStats stats;
  final Map<String, dynamic> profileProgress;
  final DateTime createdAt;
  final DateTime lastLogin;
  final List<ActivityModel> recentActivities; // Изменили на ActivityModel

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    required this.language,
    required this.theme,
    required this.balance,
    required this.isActive,
    required this.stats,
    required this.profileProgress,
    required this.createdAt,
    required this.lastLogin,
    required this.recentActivities,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'] ?? '',
      username: json['username'] ?? 'Қолданушы',
      email: json['email'] ?? '',
      role: json['role'] ?? 'user',
      language: json['language'] ?? 'kazakh',
      theme: json['theme'] ?? 'unisex',
      balance: json['balance'] ?? 0,
      isActive: json['isActive'] ?? true,
      stats: UserStats.fromJson(json['stats'] ?? {}),
      profileProgress: _parseProfileProgress(json['profileProgress']),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'].toString())
          : DateTime.now(),
      lastLogin: json['lastLogin'] != null
          ? DateTime.parse(json['lastLogin'].toString())
          : DateTime.now(),
      recentActivities: (json['recentActivities'] as List?)
          ?.map((a) => ActivityModel.fromJson(a))
          .toList() ?? [],
    );
  }

  static Map<String, dynamic> _parseProfileProgress(dynamic progress) {
    if (progress is Map<String, dynamic>) {
      return progress;
    }
    
    return {
      'alphabetLearned': 0,
      'testsCompleted': 0,
      'gamesPlayed': 0,
      'totalScore': 0,
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'role': role,
      'language': language,
      'theme': theme,
      'balance': balance,
      'isActive': isActive,
      'stats': stats.toJson(),
      'profileProgress': profileProgress,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin.toIso8601String(),
      'recentActivities': recentActivities.map((a) => a.toJson()).toList(),
    };
  }

  User copyWith({
    String? id,
    String? username,
    String? email,
    String? role,
    String? language,
    String? theme,
    int? balance,
    bool? isActive,
    UserStats? stats,
    Map<String, dynamic>? profileProgress,
    DateTime? createdAt,
    DateTime? lastLogin,
    List<ActivityModel>? recentActivities,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      role: role ?? this.role,
      language: language ?? this.language,
      theme: theme ?? this.theme,
      balance: balance ?? this.balance,
      isActive: isActive ?? this.isActive,
      stats: stats ?? this.stats,
      profileProgress: profileProgress ?? this.profileProgress,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
      recentActivities: recentActivities ?? this.recentActivities,
    );
  }

  String get formattedBalance => '$balance ⭐';
  String get status => isActive ? 'Активті' : 'Блокталған';
  Color get statusColor => isActive ? Colors.green : Colors.red;
  IconData get statusIcon => isActive ? Icons.check_circle : Icons.block;
}

class UserStats {
  final int totalTests;
  final int completedTests;
  final int totalGames;
  final int completedGames;
  final int totalScore;
  final double averageScore;
  final int streakDays;

  UserStats({
    required this.totalTests,
    required this.completedTests,
    required this.totalGames,
    required this.completedGames,
    required this.totalScore,
    required this.averageScore,
    required this.streakDays,
  });

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      totalTests: json['totalTests'] ?? 0,
      completedTests: json['completedTests'] ?? 0,
      totalGames: json['totalGames'] ?? 0,
      completedGames: json['completedGames'] ?? 0,
      totalScore: json['totalScore'] ?? 0,
      averageScore: (json['averageScore'] ?? 0).toDouble(),
      streakDays: json['streakDays'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalTests': totalTests,
      'completedTests': completedTests,
      'totalGames': totalGames,
      'completedGames': completedGames,
      'totalScore': totalScore,
      'averageScore': averageScore,
      'streakDays': streakDays,
    };
  }

  double get testCompletionRate => totalTests > 0 
      ? (completedTests / totalTests) * 100 
      : 0;
  
  double get gameCompletionRate => totalGames > 0 
      ? (completedGames / totalGames) * 100 
      : 0;
}