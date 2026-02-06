// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'screens/splash_screen.dart';
// import 'providers/auth_provider.dart';
// import 'providers/theme_provider.dart';
// import 'providers/language_provider.dart';
// import 'providers/test_provider.dart'; // Добавьте этот импорт
// import 'providers/game_provider.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   runApp(MyApp(prefs: prefs));
// }

// class MyApp extends StatelessWidget {
//   final SharedPreferences prefs;
  
//   const MyApp({Key? key, required this.prefs}) : super(key: key);
  
//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => AuthProvider(prefs: prefs)),
//         ChangeNotifierProvider(create: (_) => ThemeProvider(prefs: prefs)),
//         ChangeNotifierProvider(create: (_) => LanguageProvider(prefs: prefs)),
//         ChangeNotifierProvider(create: (_) => TestProvider()),
//         ChangeNotifierProvider(create: (_) => GameProvider()), // если есть
//       ],
//       child: Consumer3<AuthProvider, ThemeProvider, LanguageProvider>(
//         builder: (context, authProvider, themeProvider, languageProvider, child) {
//           return MaterialApp(
//             title: 'Melly Қазақ әліпбиі',
//             theme: themeProvider.currentTheme,
//             locale: const Locale('ru', 'RU'), // Используем русскую локаль для всех языков
//             supportedLocales: const [
//               Locale('ru', 'RU'), // Только русская локаль
//             ],
//             localizationsDelegates: const [
//               GlobalMaterialLocalizations.delegate,
//               GlobalWidgetsLocalizations.delegate,
//               GlobalCupertinoLocalizations.delegate,
//             ],
//             home: const SplashScreen(),
//             debugShowCheckedModeBanner: false,
//           );
//         },
//       ),
//     );
//   }
// }
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/splash_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/language_provider.dart';
import 'providers/test_provider.dart';
import 'providers/game_provider.dart';
import 'providers/admin_provider.dart';
import 'screens/admin/admin_dashboard_screen.dart'; 
import 'screens/login_screen.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  
  const MyApp({Key? key, required this.prefs}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(prefs: prefs)),
        ChangeNotifierProvider(create: (_) => ThemeProvider(prefs: prefs)),
        ChangeNotifierProvider(create: (_) => LanguageProvider(prefs: prefs)),
        ChangeNotifierProvider(create: (_) => TestProvider()),
        ChangeNotifierProvider(create: (_) => GameProvider()),
        ChangeNotifierProvider(create: (_) => AdminProvider()),
      ],
      child: Consumer3<AuthProvider, ThemeProvider, LanguageProvider>(
        builder: (context, authProvider, themeProvider, languageProvider, child) {
          return MaterialApp(
            title: 'Melly Қазақ әліпбиі',
            theme: themeProvider.currentTheme,
            locale: const Locale('ru', 'RU'),
            supportedLocales: const [
              Locale('ru', 'RU'),
              Locale('kk', 'KZ'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const SplashScreen(),
            debugShowCheckedModeBanner: false,
            routes: {
              '/login': (context) => const LoginScreen(), 
              '/admin': (context) => const AdminDashboardScreen(),
            },
          );
        },
      ),
    );
  }
}