import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  final SharedPreferences prefs;
  String _theme = 'unisex';
  
  ThemeProvider({required this.prefs}) {
    _theme = prefs.getString('theme') ?? 'unisex';
  }
  
  String get theme => _theme;
  
  ThemeData get currentTheme {
    switch (_theme) {
      case 'boy':
        return _boyTheme;
      case 'girl':
        return _girlTheme;
      default:
        return _unisexTheme;
    }
  }
  
  void setTheme(String theme) {
    _theme = theme;
    prefs.setString('theme', theme);
    notifyListeners();
  }
  
  // Тема для мальчиков
  final ThemeData _boyTheme = ThemeData(
    primaryColor: const Color(0xFF2196F3),
    primaryColorDark: const Color(0xFF1976D2),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF2196F3),
      secondary: Color(0xFF4FC3F7),
      background: Color(0xFFE3F2FD),
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F9FF),
    cardColor: Colors.white,
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1976D2)),
      displayMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2196F3)),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
    ),
    fontFamily: 'Roboto',
  );
  
  // Тема для девочек
  final ThemeData _girlTheme = ThemeData(
    primaryColor: const Color(0xFFE91E63),
    primaryColorDark: const Color(0xFFC2185B),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFFE91E63),
      secondary: Color(0xFFF8BBD0),
      background: Color(0xFFFCE4EC),
    ),
    scaffoldBackgroundColor: const Color(0xFFFFF5F9),
    cardColor: Colors.white,
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFC2185B)),
      displayMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFE91E63)),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
    ),
    fontFamily: 'Roboto',
  );
  
  // All тема
  final ThemeData _unisexTheme = ThemeData(
    primaryColor: const Color(0xFF4CAF50),
    primaryColorDark: const Color(0xFF388E3C),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF4CAF50),
      secondary: Color(0xFF8BC34A),
      background: Color(0xFFF1F8E9),
    ),
    scaffoldBackgroundColor: const Color(0xFFF9FFF9),
    cardColor: Colors.white,
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF388E3C)),
      displayMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF4CAF50)),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
    ),
    fontFamily: 'Roboto',
  );
}