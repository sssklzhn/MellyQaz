// lib/models/activity_model.dart
import 'package:flutter/material.dart';

class ActivityModel {
  final String id;
  final String type; // 'test', 'game', 'login', 'achievement'
  final String title;
  final String description;
  final int points;
  final DateTime timestamp;

  ActivityModel({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.points,
    required this.timestamp,
  });

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(
      id: json['id'] ?? '',
      type: json['type'] ?? 'activity',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      points: json['points'] ?? 0,
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'].toString())
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'description': description,
      'points': points,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  IconData get icon {
    switch (type) {
      case 'test': return Icons.quiz;
      case 'game': return Icons.games;
      case 'login': return Icons.login;
      case 'achievement': return Icons.emoji_events;
      default: return Icons.notifications;
    }
  }

  Color get iconColor {
    switch (type) {
      case 'test': return Colors.blue;
      case 'game': return Colors.green;
      case 'login': return Colors.orange;
      case 'achievement': return Colors.purple;
      default: return Colors.grey;
    }
  }
}