// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/theme_provider.dart';
// import '../providers/language_provider.dart';

// class SettingsScreen extends StatelessWidget {
//   const SettingsScreen({Key? key}) : super(key: key);
  
//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final languageProvider = Provider.of<LanguageProvider>(context);
//     final strings = languageProvider.strings;
//     final theme = Theme.of(context);
    
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(strings['settings']!),
//       ),
//       body: ListView(
//         padding: const EdgeInsets.all(20.0),
//         children: [
//           // Смена темы
//           Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     strings['select_theme']!,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _buildThemeOption(
//                         context,
//                         'boy',
//                         strings['boy_theme']!,
//                         Icons.boy,
//                         themeProvider,
//                       ),
//                       _buildThemeOption(
//                         context,
//                         'girl',
//                         strings['girl_theme']!,
//                         Icons.girl,
//                         themeProvider,
//                       ),
//                       _buildThemeOption(
//                         context,
//                         'unisex',
//                         strings['unisex_theme']!,
//                         Icons.person,
//                         themeProvider,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//           // Смена языка
//           Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     strings['change_language']!,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _buildLanguageOption(
//                         context,
//                         'kazakh',
//                         'Қазақша',
//                         languageProvider,
//                       ),
//                       _buildLanguageOption(
//                         context,
//                         'russian',
//                         'Русский',
//                         languageProvider,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//           // Другие настройки
//           Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Column(
//               children: [
//                 ListTile(
//                   leading: const Icon(Icons.notifications),
//                   title: const Text('Уведомления'),
//                   trailing: Switch(
//                     value: true,
//                     onChanged: (value) {},
//                   ),
//                 ),
//                 const Divider(height: 0),
//                 ListTile(
//                   leading: const Icon(Icons.volume_up),
//                   title: const Text('Звуки'),
//                   trailing: Switch(
//                     value: true,
//                     onChanged: (value) {},
//                   ),
//                 ),
//                 const Divider(height: 0),
//                 ListTile(
//                   leading: const Icon(Icons.music_note),
//                   title: const Text('Фоновая музыка'),
//                   trailing: Switch(
//                     value: false,
//                     onChanged: (value) {},
//                   ),
//                 ),
//                 const Divider(height: 0),
//                 ListTile(
//                   leading: const Icon(Icons.help),
//                   title: const Text('Помощь'),
//                   onTap: () {},
//                 ),
//                 const Divider(height: 0),
//                 ListTile(
//                   leading: const Icon(Icons.privacy_tip),
//                   title: const Text('Политика конфиденциальности'),
//                   onTap: () {},
//                 ),
//                 const Divider(height: 0),
//                 ListTile(
//                   leading: const Icon(Icons.info),
//                   title: const Text('О приложении'),
//                   onTap: () {},
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildThemeOption(
//     BuildContext context,
//     String theme,
//     String title,
//     IconData icon,
//     ThemeProvider themeProvider,
//   ) {
//     final isSelected = themeProvider.theme == theme;
//     final currentTheme = Theme.of(context);
    
//     return GestureDetector(
//       onTap: () => themeProvider.setTheme(theme),
//       child: Container(
//         padding: const EdgeInsets.all(15),
//         decoration: BoxDecoration(
//           color: isSelected
//               ? currentTheme.primaryColor.withOpacity(0.2)
//               : Colors.grey[100],
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: isSelected
//                 ? currentTheme.primaryColor
//                 : Colors.transparent,
//             width: 2,
//           ),
//         ),
//         child: Column(
//           children: [
//             Icon(
//               icon,
//               size: 40,
//               color: isSelected
//                   ? currentTheme.primaryColor
//                   : Colors.grey[600],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               style: TextStyle(
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                 color: isSelected
//                     ? currentTheme.primaryColor
//                     : Colors.black,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildLanguageOption(
//     BuildContext context,
//     String language,
//     String title,
//     LanguageProvider languageProvider,
//   ) {
//     final isSelected = languageProvider.language == language;
//     final currentTheme = Theme.of(context);
    
//     return GestureDetector(
//       onTap: () => languageProvider.setLanguage(language),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//         decoration: BoxDecoration(
//           color: isSelected
//               ? currentTheme.primaryColor.withOpacity(0.2)
//               : Colors.grey[100],
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: isSelected
//                 ? currentTheme.primaryColor
//                 : Colors.transparent,
//             width: 2,
//           ),
//         ),
//         child: Text(
//           title,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             color: isSelected
//                 ? currentTheme.primaryColor
//                 : Colors.black,
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/theme_provider.dart';
import '../providers/language_provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);
  
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _soundsEnabled = true;
  bool _backgroundMusicEnabled = false;
  bool _vibrationEnabled = true;
  bool _autoSaveEnabled = true;
  
  @override
  void initState() {
    super.initState();
    _loadSettings();
  }
  
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificationsEnabled = prefs.getBool('notifications') ?? true;
      _soundsEnabled = prefs.getBool('sounds') ?? true;
      _backgroundMusicEnabled = prefs.getBool('background_music') ?? false;
      _vibrationEnabled = prefs.getBool('vibration') ?? true;
      _autoSaveEnabled = prefs.getBool('auto_save') ?? true;
    });
  }
  
  Future<void> _saveSetting(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }
  
  Future<void> _resetProgress(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Прогресті қалпына келтіру'),
        content: const Text('Сіз шынымен барлық прогресті қалпына келтіргіңіз келе ме? Бұл әрекетті болдырмау мүмкін емес.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Жоқ'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Иә, қалпына келтіру'),
          ),
        ],
      ),
    );
    
    if (result == true) {
      // Прогресті қалпына келтіру логикасы
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Прогресс сәтті қалпына келтірілді'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }
  
  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Melly қолданбасы туралы'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Melly - Қазақ әліпбиін үйренуге арналған оқу қолданбасы', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text('Нұсқасы: 2.1.0'),
              SizedBox(height: 5),
              Text('Жасаған: Ikambayeva Aiym'),
              SizedBox(height: 5),
              Text('Телефоны: +7 778 871 1591'),
              SizedBox(height: 5),
              Text('Email: info@melly.kz'),
              SizedBox(height: 10),
              Text('© 2026 Melly. Барлық құқықтар қорғалған.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Жабу'),
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final strings = languageProvider.strings;
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(strings['settings'] ?? 'Баптаулар'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // Профильге өту
            },
            tooltip: 'Профиль',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Тақырып таңдау
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings['select_theme'] ?? 'Тақырып таңдау',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Сізге ұнайтын стильді таңдаңыз',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildThemeOption(
                              context,
                              'boy',
                              'Ұлдарға',
                              Icons.boy,
                              themeProvider,
                            ),
                            _buildThemeOption(
                              context,
                              'girl',
                              'Қыздарға',
                              Icons.girl,
                              themeProvider,
                            ),
                            _buildThemeOption(
                              context,
                              'unisex',
                              'Барлығына',
                              Icons.person,
                              themeProvider,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Тілді өзгерту
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings['change_language'] ?? 'Тілді өзгерту',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Қолданба тілін өзгертіңіз',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildLanguageOption(
                              context,
                              'kazakh',
                              'Қазақша 🇰🇿',
                              languageProvider,
                            ),
                            _buildLanguageOption(
                              context,
                              'russian',
                              'Русский 🇷🇺',
                              languageProvider,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Дыбыс баптаулары
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Row(
                          children: [
                            Icon(Icons.volume_up, color: theme.primaryColor),
                            const SizedBox(width: 12),
                            Text(
                              'Дыбыс баптаулары',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SwitchListTile(
                        title: const Text('Хабарландырулар'),
                        subtitle: const Text('Жаңа хабарламалар туралы хабарландырулар'),
                        value: _notificationsEnabled,
                        onChanged: (value) {
                          setState(() => _notificationsEnabled = value);
                          _saveSetting('notifications', value);
                        },
                        secondary: const Icon(Icons.notifications),
                      ),
                      SwitchListTile(
                        title: const Text('Дыбыстар'),
                        subtitle: const Text('Ойын мен тесттердегі дыбыстар'),
                        value: _soundsEnabled,
                        onChanged: (value) {
                          setState(() => _soundsEnabled = value);
                          _saveSetting('sounds', value);
                        },
                        secondary: const Icon(Icons.music_note),
                      ),
                      SwitchListTile(
                        title: const Text('Фондық музыка'),
                        subtitle: const Text('Артқы пландағы музыка'),
                        value: _backgroundMusicEnabled,
                        onChanged: (value) {
                          setState(() => _backgroundMusicEnabled = value);
                          _saveSetting('background_music', value);
                        },
                        secondary: const Icon(Icons.headphones),
                      ),
                      SwitchListTile(
                        title: const Text('Діріл'),
                        subtitle: const Text('Жеңіл діріл эффектілері'),
                        value: _vibrationEnabled,
                        onChanged: (value) {
                          setState(() => _vibrationEnabled = value);
                          _saveSetting('vibration', value);
                        },
                        secondary: const Icon(Icons.vibration),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Желі баптаулары
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Row(
                          children: [
                            Icon(Icons.cloud, color: theme.primaryColor),
                            const SizedBox(width: 12),
                            Text(
                              'Желі баптаулары',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SwitchListTile(
                        title: const Text('Автосақтау'),
                        subtitle: const Text('Автоматты түрде прогресті сақтау'),
                        value: _autoSaveEnabled,
                        onChanged: (value) {
                          setState(() => _autoSaveEnabled = value);
                          _saveSetting('auto_save', value);
                        },
                        secondary: const Icon(Icons.save),
                      ),
                      ListTile(
                        leading: const Icon(Icons.sync),
                        title: const Text('Деректерді синхрондау'),
                        subtitle: const Text('Желідегі деректермен синхрондау'),
                        trailing: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Деректер сәтті синхрондалды'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          child: const Text('Синхрондау'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          ),
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.backup),
                        title: const Text('Резервтік көшірме жасау'),
                        subtitle: const Text('Прогрестің резервтік көшірмесін жасау'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Резервтік көшірме сәтті жасалды'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Аккаунт баптаулары
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Row(
                          children: [
                            Icon(Icons.account_circle, color: theme.primaryColor),
                            const SizedBox(width: 12),
                            Text(
                              'Аккаунт баптаулары',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.person),
                        title: const Text('Профильді өзгерту'),
                        subtitle: const Text('Атыңызды, фотоңызды өзгерту'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Профиль өзгерту беті ашылады'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('Email өзгерту'),
                        subtitle: const Text('Электрондық поштаны өзгерту'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Email өзгерту беті ашылады'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.lock),
                        title: const Text('Құпия сөзді өзгерту'),
                        subtitle: const Text('Жаңа құпия сөзді орнату'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Құпия сөз өзгерту беті ашылады'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Қосымша баптаулар
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Row(
                          children: [
                            Icon(Icons.settings, color: theme.primaryColor),
                            const SizedBox(width: 12),
                            Text(
                              'Қосымша баптаулар',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.delete),
                        title: const Text('Кэшті тазарту'),
                        subtitle: const Text('Кэштелген файлдарды жою'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Кэш сәтті тазартылды'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.restore),
                        title: const Text('Прогресті қалпына келтіру'),
                        subtitle: const Text('Барлық прогресті қалпына келтіру'),
                        onTap: () => _resetProgress(context),
                      ),
                      ListTile(
                        leading: const Icon(Icons.help),
                        title: const Text('Көмек'),
                        subtitle: const Text('Қолданбаны қалай пайдалану керек'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Көмек бөлімі ашылады'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.privacy_tip),
                        title: const Text('Құпиялылық саясаты'),
                        subtitle: const Text('Құпиялылық туралы ақпарат'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Құпиялылық саясаты ашылады'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.description),
                        title: const Text('Пайдаланушы келісімі'),
                        subtitle: const Text('Қолдану шарттары'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Пайдаланушы келісімі ашылады'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Қолданба туралы
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.info),
                        title: const Text('Қолданба туралы'),
                        subtitle: const Text('Нұсқасы, дамушылар туралы'),
                        onTap: () => _showAboutDialog(context),
                      ),
                      ListTile(
                        leading: const Icon(Icons.star),
                        title: const Text('Бағалаңыз'),
                        subtitle: const Text('Google Play Store-да бағалаңыз'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Бағалау беті ашылады'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.share),
                        title: const Text('Бөлісу'),
                        subtitle: const Text('Досыңызбен бөлісіңіз'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Бөлісу опциялары ашылады'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Шығу батырмасы
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: const Text(
                      'Шығу',
                      style: TextStyle(fontSize: 16),
                    ),
                    onPressed: () async {
  await authProvider.logout();

  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const LoginScreen()),
    (route) => false,
  );
}, 

style: ElevatedButton.styleFrom(
  backgroundColor: Colors.red,
  foregroundColor: Colors.white,
  padding: const EdgeInsets.symmetric(vertical: 16),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
),
                  )
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildThemeOption(
    BuildContext context,
    String theme,
    String title,
    IconData icon,
    ThemeProvider themeProvider,
  ) {
    final isSelected = themeProvider.theme == theme;
    final currentTheme = Theme.of(context);
    
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          onTap: () => themeProvider.setTheme(theme),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected
                  ? currentTheme.primaryColor.withOpacity(0.15)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? currentTheme.primaryColor
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 32,
                  color: isSelected
                      ? currentTheme.primaryColor
                      : Colors.grey[600],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected
                        ? currentTheme.primaryColor
                        : Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildLanguageOption(
    BuildContext context,
    String language,
    String title,
    LanguageProvider languageProvider,
  ) {
    final isSelected = languageProvider.language == language;
    final currentTheme = Theme.of(context);
    
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          onTap: () => languageProvider.setLanguage(language),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isSelected
                  ? currentTheme.primaryColor.withOpacity(0.15)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? currentTheme.primaryColor
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected
                    ? currentTheme.primaryColor
                    : Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}