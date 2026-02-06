// // lib/models/admin_stats_model.dart
// class AdminStatistics {
//   final int totalUsers;
//   final int activeUsers;
//   final int newUsersToday;
//   final int totalAdmins;
//   final int totalBalance;
//   final int totalTestsTaken;
//   final int totalGamesPlayed;
//   final PlatformStats platformStats;
//   final LanguageStats languageStats;
//   final List<GrowthData> weeklyGrowth;

//   AdminStatistics({
//     required this.totalUsers,
//     required this.activeUsers,
//     required this.newUsersToday,
//     required this.totalAdmins,
//     required this.totalBalance,
//     required this.totalTestsTaken,
//     required this.totalGamesPlayed,
//     required this.platformStats,
//     required this.languageStats,
//     required this.weeklyGrowth,
//   });

//   factory AdminStatistics.fromJson(Map<String, dynamic> json) {
//     return AdminStatistics(
//       totalUsers: json['totalUsers'] ?? 0,
//       activeUsers: json['activeUsers'] ?? 0,
//       newUsersToday: json['newUsersToday'] ?? 0,
//       totalAdmins: json['totalAdmins'] ?? 0,
//       totalBalance: json['totalBalance'] ?? 0,
//       totalTestsTaken: json['totalTestsTaken'] ?? 0,
//       totalGamesPlayed: json['totalGamesPlayed'] ?? 0,
//       platformStats: PlatformStats.fromJson(json['platformStats'] ?? {}),
//       languageStats: LanguageStats.fromJson(json['languageStats'] ?? {}),
//       weeklyGrowth: (json['weeklyGrowth'] as List?)
//           ?.map((g) => GrowthData.fromJson(g))
//           .toList() ?? [],
//     );
//   }

//   String get formattedTotalBalance => '$totalBalance ⭐';
//   double get userActivityRate => totalUsers > 0 
//       ? (activeUsers / totalUsers) * 100 
//       : 0;
// }

// class PlatformStats {
//   final int webUsers;
//   final int androidUsers;
//   final int iosUsers;
//   final int otherUsers;

//   PlatformStats({
//     required this.webUsers,
//     required this.androidUsers,
//     required this.iosUsers,
//     required this.otherUsers,
//   });

//   factory PlatformStats.fromJson(Map<String, dynamic> json) {
//     return PlatformStats(
//       webUsers: json['webUsers'] ?? 0,
//       androidUsers: json['androidUsers'] ?? 0,
//       iosUsers: json['iosUsers'] ?? 0,
//       otherUsers: json['otherUsers'] ?? 0,
//     );
//   }

//   int get total => webUsers + androidUsers + iosUsers + otherUsers;
//   double get webPercentage => total > 0 ? (webUsers / total) * 100 : 0;
//   double get androidPercentage => total > 0 ? (androidUsers / total) * 100 : 0;
//   double get iosPercentage => total > 0 ? (iosUsers / total) * 100 : 0;
// }

// class LanguageStats {
//   final int kazakhUsers;
//   final int russianUsers;
//   final int englishUsers;

//   LanguageStats({
//     required this.kazakhUsers,
//     required this.russianUsers,
//     required this.englishUsers,
//   });

//   factory LanguageStats.fromJson(Map<String, dynamic> json) {
//     return LanguageStats(
//       kazakhUsers: json['kazakhUsers'] ?? 0,
//       russianUsers: json['russianUsers'] ?? 0,
//       englishUsers: json['englishUsers'] ?? 0,
//     );
//   }

//   int get total => kazakhUsers + russianUsers + englishUsers;
//   double get kazakhPercentage => total > 0 ? (kazakhUsers / total) * 100 : 0;
//   double get russianPercentage => total > 0 ? (russianUsers / total) * 100 : 0;
// }

// class GrowthData {
//   final String day;
//   final int newUsers;
//   final int activeUsers;
//   final int testsTaken;
//   final int gamesPlayed;

//   GrowthData({
//     required this.day,
//     required this.newUsers,
//     required this.activeUsers,
//     required this.testsTaken,
//     required this.gamesPlayed,
//   });

//   factory GrowthData.fromJson(Map<String, dynamic> json) {
//     return GrowthData(
//       day: json['day'] ?? '',
//       newUsers: json['newUsers'] ?? 0,
//       activeUsers: json['activeUsers'] ?? 0,
//       testsTaken: json['testsTaken'] ?? 0,
//       gamesPlayed: json['gamesPlayed'] ?? 0,
//     );
//   }
// }
// lib/models/admin_stats_model.dart
// lib/models/admin_stats_model.dart
import 'package:flutter/material.dart';

class AdminStatistics {
  final int totalUsers;
  final int activeUsers;
  final int newUsersToday;
  final int totalAdmins;
  final int totalBalance;
  final int totalTestsTaken;
  final int totalGamesPlayed;
  final PlatformStats platformStats;
  final LanguageStats languageStats;
  final List<GrowthData> weeklyGrowth;

  AdminStatistics({
    required this.totalUsers,
    required this.activeUsers,
    required this.newUsersToday,
    required this.totalAdmins,
    required this.totalBalance,
    required this.totalTestsTaken,
    required this.totalGamesPlayed,
    required this.platformStats,
    required this.languageStats,
    required this.weeklyGrowth,
  });

  /// ✅ fromJson
  factory AdminStatistics.fromJson(Map<String, dynamic> json) {
    return AdminStatistics(
      totalUsers: json['totalUsers'] ?? 0,
      activeUsers: json['activeUsers'] ?? 0,
      newUsersToday: json['newUsersToday'] ?? 0,
      totalAdmins: json['totalAdmins'] ?? 0,
      totalBalance: json['totalBalance'] ?? 0,
      totalTestsTaken: json['totalTestsTaken'] ?? 0,
      totalGamesPlayed: json['totalGamesPlayed'] ?? 0,
      platformStats:
          PlatformStats.fromJson(json['platformStats'] ?? {}),
      languageStats:
          LanguageStats.fromJson(json['languageStats'] ?? {}),
      weeklyGrowth: (json['weeklyGrowth'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((e) => GrowthData.fromJson(e))
          .toList(),
    );
  }

  String get formattedTotalBalance {
    if (totalBalance >= 1000000) {
      return '${(totalBalance / 1000000).toStringAsFixed(1)}M';
    } else if (totalBalance >= 1000) {
      return '${(totalBalance / 1000).toStringAsFixed(1)}K';
    }
    return totalBalance.toString();
  }

  double get userActivityRate {
    return totalUsers > 0 ? (activeUsers / totalUsers * 100) : 0;
  }
}

/* ================= PLATFORM STATS ================= */

class PlatformStats {
  final int webUsers;
  final int androidUsers;
  final int iosUsers;
  final int otherUsers;

  PlatformStats({
    required this.webUsers,
    required this.androidUsers,
    required this.iosUsers,
    required this.otherUsers,
  });

  factory PlatformStats.fromJson(Map<String, dynamic> json) {
    return PlatformStats(
      webUsers: json['webUsers'] ?? 0,
      androidUsers: json['androidUsers'] ?? 0,
      iosUsers: json['iosUsers'] ?? 0,
      otherUsers: json['otherUsers'] ?? 0,
    );
  }

  int get total => webUsers + androidUsers + iosUsers + otherUsers;
}

/* ================= LANGUAGE STATS ================= */

class LanguageStats {
  final int kazakhUsers;
  final int russianUsers;
  final int englishUsers;

  LanguageStats({
    required this.kazakhUsers,
    required this.russianUsers,
    required this.englishUsers,
  });

  factory LanguageStats.fromJson(Map<String, dynamic> json) {
    return LanguageStats(
      kazakhUsers: json['kazakhUsers'] ?? 0,
      russianUsers: json['russianUsers'] ?? 0,
      englishUsers: json['englishUsers'] ?? 0,
    );
  }

  int get total => kazakhUsers + russianUsers + englishUsers;
}

/* ================= GROWTH DATA ================= */

class GrowthData {
  final String day;
  final int newUsers;
  final int activeUsers;
  final int testsTaken;

  GrowthData({
    required this.day,
    required this.newUsers,
    required this.activeUsers,
    required this.testsTaken,
  });

  factory GrowthData.fromJson(Map<String, dynamic> json) {
    return GrowthData(
      day: json['day'] ?? '',
      newUsers: json['newUsers'] ?? 0,
      activeUsers: json['activeUsers'] ?? 0,
      testsTaken: json['testsTaken'] ?? 0,
    );
  }
}

/* ================= ADMIN ACTIVITY ================= */

class AdminActivity {
  final String id;
  final String type;
  final String title;
  final String description;
  final int points;
  final DateTime timestamp;

  AdminActivity({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.points,
    required this.timestamp,
  });

  factory AdminActivity.fromJson(Map<String, dynamic> json) {
    return AdminActivity(
      id: json['_id']?.toString() ?? '',
      type: json['type'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      points: json['points'] ?? 0,
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
    );
  }

  IconData get icon {
    switch (type) {
      case 'test':
        return Icons.quiz;
      case 'game':
        return Icons.games;
      case 'achievement':
        return Icons.emoji_events;
      default:
        return Icons.notifications;
    }
  }

  Color get iconColor {
    switch (type) {
      case 'test':
        return Colors.purple;
      case 'game':
        return Colors.orange;
      case 'achievement':
        return Colors.amber;
      default:
        return Colors.blue;
    }
  }
}
