import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'alphabet_screen.dart';
import 'tests_screen.dart';
import 'games_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import '../providers/language_provider.dart';
import '../providers/auth_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);
  
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    const AlphabetScreen(),
    const TestsScreen(),
    const GamesScreen(),
    const ProfileScreen(),
    const SettingsScreen(),
  ];
  
  @override
  Widget build(BuildContext context) {
    final language = Provider.of<LanguageProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final strings = language.strings;
    
    final List<BottomNavigationBarItem> bottomNavItems = [
      BottomNavigationBarItem(
        icon: const Icon(Icons.abc),
        label: strings['alphabet'],
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.quiz),
        label: strings['tests'],
      ),
       BottomNavigationBarItem(
        icon: const Icon(Icons.games), 
        label: strings['games'] ?? 'Игры', 
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.person),
        label: strings['profile'],
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.settings),
        label: strings['settings'],
      ),
    ];
    
    return Scaffold(
      appBar: AppBar(
        title: Text(strings['app_title']!),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(strings['logout']!),
                  content: Text(strings['logout_confirm']!),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(strings['cancel']!),
                    ),
                    TextButton(
                      onPressed: () {
                        authProvider.logout();
                        Navigator.pop(context);
                      },
                      child: Text(strings['confirm']!, style: const TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: bottomNavItems,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}