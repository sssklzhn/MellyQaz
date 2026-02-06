// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/auth_provider.dart';
// import '../providers/language_provider.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({Key? key}) : super(key: key);
  
//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);
//     final language = Provider.of<LanguageProvider>(context);
//     final strings = language.strings;
//     final user = authProvider.user;
    
//     if (user == null) {
//       return const Center(child: CircularProgressIndicator());
//     }
    
//     final progress = user['profileProgress'] ?? {};
//     final theme = Theme.of(context);
    
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               height: 200,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     theme.primaryColor,
//                     theme.colorScheme.secondary,
//                   ],
//                 ),
//                 borderRadius: const BorderRadius.only(
//                   bottomLeft: Radius.circular(30),
//                   bottomRight: Radius.circular(30),
//                 ),
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 100,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white,
//                         border: Border.all(color: Colors.white, width: 3),
//                       ),
//                       child: Icon(
//                         Icons.person,
//                         size: 60,
//                         color: theme.primaryColor,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       user['username'],
//                       style: const TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     Text(
//                       user['email'],
//                       style: const TextStyle(color: Colors.white70),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 children: [
//                   // Статистика
//                   Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         children: [
//                           Text(
//                             strings['progress']!,
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 20),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               _buildStatItem(
//                                 Icons.abc,
//                                 '${progress['alphabetLearned'] ?? 0}',
//                                 strings['letters_learned']!,
//                                 Colors.blue,
//                               ),
//                               _buildStatItem(
//                                 Icons.quiz,
//                                 '${progress['testsCompleted'] ?? 0}',
//                                 strings['tests_completed']!,
//                                 Colors.green,
//                               ),
//                               _buildStatItem(
//                                 Icons.games,
//                                 '${progress['gamesPlayed'] ?? 0}',
//                                 strings['games_played']!,
//                                 Colors.orange,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   // Достижения
//                   Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             strings['achievements']!,
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 15),
//                           GridView.count(
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             crossAxisCount: 4,
//                             crossAxisSpacing: 10,
//                             mainAxisSpacing: 10,
//                             children: List.generate(8, (index) => _buildAchievement(index)),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   // Рейтинг
//                   Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 strings['leaderboard']!,
//                                 style: const TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Chip(
//                                 label: Text(
//                                   '${progress['totalScore'] ?? 0} ${strings['score']!.toLowerCase()}',
//                                   style: const TextStyle(color: Colors.white),
//                                 ),
//                                 backgroundColor: theme.primaryColor,
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 15),
//                           Text(
//                             strings['your_place']!,
//                             style: const TextStyle(fontSize: 16),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildStatItem(IconData icon, String value, String label, Color color) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.2),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(icon, color: color, size: 24),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 12, color: Colors.grey),
//         ),
//       ],
//     );
//   }
  
//   Widget _buildAchievement(int index) {
//     final List<Map<String, dynamic>> achievements = [
//       {'icon': Icons.star, 'color': Colors.amber, 'title': 'Новичок'},
//       {'icon': Icons.abc, 'color': Colors.blue, 'title': 'Алфавит'},
//       {'icon': Icons.flash_on, 'color': Colors.orange, 'title': 'Быстрый'},
//       {'icon': Icons.timer, 'color': Colors.green, 'title': 'Упорный'},
//       {'icon': Icons.grade, 'color': Colors.purple, 'title': 'Отличник'},
//       {'icon': Icons.celebration, 'color': Colors.red, 'title': 'Победитель'},
//       {'icon': Icons.language, 'color': Colors.teal, 'title': 'Полиглот'},
//       {'icon': Icons.emoji_events, 'color': Colors.deepOrange, 'title': 'Чемпион'},
//     ];
    
//     final achievement = achievements[index];
//     final isUnlocked = index < 3; // Пример: первые 3 достижения разблокированы
    
//     return Column(
//       children: [
//         Container(
//           width: 50,
//           height: 50,
//           decoration: BoxDecoration(
//             color: isUnlocked
//                 ? achievement['color'].withOpacity(0.2)
//                 : Colors.grey.withOpacity(0.2),
//             shape: BoxShape.circle,
//             border: Border.all(
//               color: isUnlocked ? achievement['color'] : Colors.grey,
//               width: 2,
//             ),
//           ),
//           child: Icon(
//             achievement['icon'],
//             color: isUnlocked ? achievement['color'] : Colors.grey,
//           ),
//         ),
//         const SizedBox(height: 5),
//         Text(
//           achievement['title'],
//           style: TextStyle(
//             fontSize: 10,
//             color: isUnlocked ? Colors.black : Colors.grey,
//           ),
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);
  
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  
  @override
  void initState() {
    super.initState();
    _loadData();
  }
  
  Future<void> _loadData() async {
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() => _isLoading = false);
  }
  
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final language = Provider.of<LanguageProvider>(context);
    final strings = language.strings;
    
    final user = authProvider.user ?? {
      'username': 'Қонақ',
      'email': 'email@мысал.com',
      'role': 'пайдаланушы',
      'id': 'белгісіз',
      'theme': 'жарық',
      'language': 'қазақша',
    };
    
    final stats = authProvider.userStats;
    
    if (_isLoading) {
      return _buildLoadingScreen(strings);
    }
    
    final theme = Theme.of(context);
    final level = _calculateUserLevel(stats);
    final username = user['username']?.toString() ?? 'Қонақ';
    final email = user['email']?.toString() ?? 'email@мысал.com';
    
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Жоғарғы профиль бөлігі - ЖАҢАЛАУ
              SliverAppBar(
                expandedHeight: 400, // Биіктікті арттырдым
                floating: false,
                pinned: false,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          theme.primaryColor,
                          theme.colorScheme.secondary,
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Аватар
                          Container(
                            width: 85,
                            height: 85,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(color: Colors.white, width: 3),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.person,
                              size: 48,
                              color: theme.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 15),
                          
                          // Адам аты - ЕНГІЗЕ ҮЛКЕН ӨЗГЕРІСТЕР
                          Container(
                            constraints: const BoxConstraints(
                              maxWidth: 280, // Максималды ені
                            ),
                            child: Text(
                              username,
                              style: const TextStyle(
                                fontSize: 22, // Үлкейттік
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1.2, // Жол аралығын арттырдық
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2, // Екі жолға дейін
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          
                          const SizedBox(height: 6),
                          
                          // Email - ЕНГІЗЕ ҮЛКЕН ӨЗГЕРІСТЕР
                          Container(
                            constraints: const BoxConstraints(
                              maxWidth: 280,
                            ),
                            child: Text(
                              email,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14, // Үлкейттік
                                height: 1.2,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2, // Екі жолға дейін
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          
                          const SizedBox(height: 10),
                          
                          // Рөл мен деңгей
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  (user['role']?.toString() == 'admin' ? 'Әкімші' : 'Пайдаланушы'),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Chip(
                                label: Text(
                                  'Дәреже $level',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                  ),
                                ),
                                backgroundColor: Colors.black.withOpacity(0.3),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 15),
                          
                          // Қосымша ақпарат
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildMiniStat(
                                  Icons.abc,
                                  '${stats['alphabetLearned'] ?? 0}',
                                  'Әріп',
                                ),
                                _buildMiniStat(
                                  Icons.quiz,
                                  '${stats['testsCompleted'] ?? 0}',
                                  'Тест',
                                ),
                                _buildMiniStat(
                                  Icons.games,
                                  '${stats['gamesPlayed'] ?? 0}',
                                  'Ойын',
                                ),
                                _buildMiniStat(
                                  Icons.star,
                                  '${stats['totalScore'] ?? 0}',
                                  'Ұпай',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              // Негізгі мазмұн
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Статистика карточкасы
                      _buildStatsCard(stats, strings, theme),
                      
                      const SizedBox(height: 16),
                      
                      // Жетістіктер карточкасы
                      _buildAchievementsCard(stats, strings),
                      
                      const SizedBox(height: 16),
                      
                      // Белсенділік карточкасы
                      _buildActivityCard(stats, strings),
                      
                      const SizedBox(height: 16),
                      
                      // Әрекеттер батырмалары
                      _buildActionButtons(authProvider, context, strings),
                      
                      const SizedBox(height: 16),
                      
                      // Тіркелгі ақпараты - ЕНГІЗЕ ҮЛКЕН ӨЗГЕРІСТЕР
                      _buildAccountInfoCard(user, username, email),
                      
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildMiniStat(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
  
  Widget _buildLoadingScreen(Map<String, String> strings) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.blue,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            strings['loading'] ?? 'Жүктелуде...',
            style: const TextStyle(
              fontSize: 14,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatsCard(Map<String, dynamic> stats, Map<String, String> strings, ThemeData theme) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  strings['progress'] ?? 'Прогресс',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh, size: 20),
                  onPressed: _loadData,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  tooltip: strings['refresh'] ?? 'Жаңарту',
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Негізгі статистика
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              childAspectRatio: 1.1,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: [
                _buildStatCardItem(
                  Icons.abc,
                  '${stats['alphabetLearned'] ?? 0}',
                  'Әріптер',
                  '${stats['alphabetLearned'] ?? 0}/42',
                  Colors.blue,
                ),
                _buildStatCardItem(
                  Icons.quiz,
                  '${stats['testsCompleted'] ?? 0}',
                  'Тесттер',
                  'орындалды',
                  Colors.green,
                ),
                _buildStatCardItem(
                  Icons.games,
                  '${stats['gamesPlayed'] ?? 0}',
                  'Ойындар',
                  'ойналды',
                  Colors.orange,
                ),
                _buildStatCardItem(
                  Icons.star,
                  '${stats['totalScore'] ?? 0}',
                  'Ұпайлар',
                  'жиналды',
                  Colors.purple,
                ),
                _buildStatCardItem(
                  Icons.account_balance_wallet,
                  '${stats['totalBalance'] ?? 0}',
                  'Баланс',
                  '⭐',
                  Colors.amber,
                ),
                _buildStatCardItem(
                  Icons.emoji_events,
                  '${(stats['unlockedAchievements'] as List?)?.length ?? 0}',
                  'Жетістік',
                  '8-ден',
                  Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatCardItem(IconData icon, String value, String title, String subtitle, Color color) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(0.08),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[600],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
  
  Widget _buildAchievementsCard(Map<String, dynamic> stats, Map<String, String> strings) {
    final unlockedCount = (stats['unlockedAchievements'] as List?)?.length ?? 0;
    
    return Card(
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
              strings['achievements'] ?? 'Жетістіктер',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$unlockedCount жетістік ашылды (8-ден)',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.85,
                ),
                itemCount: 8,
                itemBuilder: (context, index) => _buildAchievementItem(stats, index),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildAchievementItem(Map<String, dynamic> stats, int index) {
    final List<Map<String, dynamic>> allAchievements = [
      {
        'id': 'beginner',
        'icon': Icons.star,
        'color': Colors.amber,
        'title': 'Жаңа келген',
      },
      {
        'id': 'first_test',
        'icon': Icons.quiz,
        'color': Colors.blue,
        'title': 'Бірінші тест',
      },
      {
        'id': 'alphabet_master',
        'icon': Icons.abc,
        'color': Colors.green,
        'title': 'Әліпби шебері',
      },
      {
        'id': 'game_champion',
        'icon': Icons.games,
        'color': Colors.orange,
        'title': 'Ойын чемпионы',
      },
      {
        'id': 'fast_learner',
        'icon': Icons.flash_on,
        'color': Colors.red,
        'title': 'Жылдам оқушы',
      },
      {
        'id': 'consistency_king',
        'icon': Icons.trending_up,
        'color': Colors.purple,
        'title': 'Тұрақтылық патшасы',
      },
      {
        'id': 'score_master',
        'icon': Icons.emoji_events,
        'color': Colors.teal,
        'title': 'Ұпай шебері',
      },
      {
        'id': 'language_expert',
        'icon': Icons.language,
        'color': Colors.indigo,
        'title': 'Тіл эксперті',
      },
    ];
    
    final achievement = allAchievements[index];
    final unlockedAchievements = List<String>.from(stats['unlockedAchievements'] ?? []);
    final isUnlocked = unlockedAchievements.contains(achievement['id']);
    
    return Tooltip(
      message: _getAchievementDescription(achievement['id']),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: isUnlocked
                  ? (achievement['color'] as Color).withOpacity(0.15)
                  : Colors.grey.withOpacity(0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: isUnlocked ? achievement['color'] as Color : Colors.grey.shade300,
                width: 2,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  achievement['icon'] as IconData,
                  color: isUnlocked ? achievement['color'] as Color : Colors.grey[400],
                  size: 20,
                ),
                if (!isUnlocked)
                  Positioned(
                    top: 2,
                    right: 2,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.grey[700],
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.lock,
                        size: 9,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            achievement['title'] ?? '',
            style: TextStyle(
              fontSize: 9,
              color: isUnlocked ? Colors.black : Colors.grey[500],
              fontWeight: isUnlocked ? FontWeight.w600 : FontWeight.normal,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
  
  String _getAchievementDescription(String id) {
    switch (id) {
      case 'beginner':
        return 'Қолданбаға тіркелдіңіз';
      case 'first_test':
        return 'Бірінші тестті орындадыңыз';
      case 'alphabet_master':
        return '10+ әріпті үйрендіңіз';
      case 'game_champion':
        return '10+ ойын ойнадыңыз';
      case 'fast_learner':
        return '500+ ұпай жинадыңыз';
      case 'consistency_king':
        return '7+ күн бірізді белсенді болдыңыз';
      case 'score_master':
        return '1000+ ұпай жинадыңыз';
      case 'language_expert':
        return 'Барлық жетістіктерді аштыңыз';
      default:
        return '';
    }
  }
  
  Widget _buildActivityCard(Map<String, dynamic> stats, Map<String, String> strings) {
    return Card(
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
              strings['activity'] ?? 'Белсенділік',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Column(
              children: [
                _buildActivityRowItem(
                  Icons.trending_up,
                  'Үздіксіз күндер',
                  '${stats['streakDays'] ?? 0} күн',
                  Colors.green,
                ),
                const SizedBox(height: 10),
                _buildActivityRowItem(
                  Icons.timer,
                  'Жалпы уақыт',
                  '${stats['totalTimeSpent'] ?? 0} минут',
                  Colors.blue,
                ),
                const SizedBox(height: 10),
                _buildActivityRowItem(
                  Icons.leaderboard,
                  'Рейтингтегі орын',
                  '#${stats['leaderboardPosition'] ?? 100}',
                  Colors.orange,
                ),
                const SizedBox(height: 10),
                _buildActivityRowItem(
                  Icons.calendar_today,
                  'Соңғы белсенділік',
                  _formatDate(stats['lastActivity']),
                  Colors.purple,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActivityRowItem(IconData icon, String title, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildActionButtons(AuthProvider authProvider, BuildContext context, Map<String, String> strings) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            icon: const Icon(Icons.add, size: 18),
            label: Text(
              strings['add_activity'] ?? 'Белсенділік қосу',
              style: const TextStyle(fontSize: 14),
            ),
            onPressed: () {
              authProvider.simulateActivity();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Белсенділік қосылды!'),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 1),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: () {
            authProvider.debugPrintData();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Мәліметтер консольде көрсетілді'),
                backgroundColor: Colors.blue,
                duration: Duration(seconds: 1),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor: Colors.grey[700],
          ),
          child: const Icon(Icons.bug_report, size: 20),
        ),
      ],
    );
  }
  
  Widget _buildAccountInfoCard(Map<String, dynamic> user, String username, String email) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Тіркелгі ақпараты',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            
            // Адам аты - ЕРЕКШЕ НҰСҚА
            _buildInfoRow(
              'Аты-жөні:',
              username,
              Icons.person,
              Colors.blue,
            ),
            
            const SizedBox(height: 10),
            
            // Email - ЕРЕКШЕ НҰСҚА
            _buildInfoRow(
              'Email:',
              email,
              Icons.email,
              Colors.green,
            ),
            
            const SizedBox(height: 10),
            
            // Басқа ақпарат
            Row(
              children: [
                Expanded(
                  child: _buildInfoBox(
                    'Тіркелгі ID',
                    user['id']?.toString() ?? 'N/A',
                    Icons.fingerprint,
                    Colors.purple,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildInfoBox(
                    'Рөлі',
                    (user['role']?.toString() == 'admin' ? 'Әкімші' : 'Пайдаланушы'),
                    Icons.security,
                    Colors.orange,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 10),
            
            Row(
              children: [
                Expanded(
                  child: _buildInfoBox(
                    'Тілі',
                    user['language']?.toString() == 'kazakh' ? 'Қазақша' : 'Орысша',
                    Icons.language,
                    Colors.teal,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildInfoBox(
                    'Тақырыбы',
                    _getThemeName(user['theme']?.toString()),
                    Icons.palette,
                    Colors.indigo,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoBox(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
  
  String _getThemeName(String? theme) {
    switch (theme) {
      case 'light':
        return 'Жарық';
      case 'dark':
        return 'Қараңғы';
      case 'unisex':
        return 'Бейтарап';
      default:
        return 'Жарық';
    }
  }
  
  int _calculateUserLevel(Map<String, dynamic> stats) {
    final alphabet = stats['alphabetLearned'] ?? 0;
    final tests = stats['testsCompleted'] ?? 0;
    final games = stats['gamesPlayed'] ?? 0;
    final score = stats['totalScore'] ?? 0;
    
    final totalPoints = alphabet + tests + games + (score ~/ 100);
    
    if (totalPoints < 20) return 1;
    if (totalPoints < 50) return 2;
    if (totalPoints < 100) return 3;
    if (totalPoints < 200) return 4;
    if (totalPoints < 500) return 5;
    if (totalPoints < 1000) return 6;
    return 7;
  }
  
  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'Бүгін';
    
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);
      
      if (difference.inMinutes < 1) return 'Жаңа ғана';
      if (difference.inMinutes < 60) return '${difference.inMinutes} мин. бұрын';
      if (difference.inHours < 24) return '${difference.inHours} сағ. бұрын';
      if (difference.inDays < 7) return '${difference.inDays} күн бұрын';
      
      return '${date.day}.${date.month}.${date.year}';
    } catch (e) {
      return 'Бүгін';
    }
  }
}