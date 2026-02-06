import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LeaderboardProvider with ChangeNotifier {
  List<dynamic> _experienceLeaderboard = [];
  List<dynamic> _streakLeaderboard = [];
  Map<String, dynamic>? _myPosition;
  bool _isLoading = false;
  
  List<dynamic> get experienceLeaderboard => _experienceLeaderboard;
  List<dynamic> get streakLeaderboard => _streakLeaderboard;
  Map<String, dynamic>? get myPosition => _myPosition;
  bool get isLoading => _isLoading;
  
  Future<void> fetchExperienceLeaderboard(String language) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/leaderboard/experience/$language'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _experienceLeaderboard = data['leaderboard'];
      }
    } catch (error) {
      print('Ошибка загрузки рейтинга: $error');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> fetchStreakLeaderboard(String language) async {
    try {
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/leaderboard/streak/$language'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _streakLeaderboard = data['leaderboard'];
      }
    } catch (error) {
      print('Ошибка загрузки рейтинга серий: $error');
    }
  }
  
  Future<void> fetchMyPosition(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/leaderboard/my-position/$userId'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _myPosition = data;
      }
    } catch (error) {
      print('Ошибка загрузки позиции: $error');
    }
  }
}