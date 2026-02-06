// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';
// import 'package:intl/intl.dart';
// import '../../providers/admin_provider.dart';
// import '../../providers/auth_provider.dart';
// import '../../models/admin_stats_model.dart';
// import 'admin_users_screen.dart';
// import 'admin_statistics_screen.dart';
// import 'admin_settings_screen.dart';
// import 'admin_reports_screen.dart';
// import '../../models/activity_model.dart';
// import '../../models/admin_stats_model.dart';


// class AdminDashboardScreen extends StatelessWidget {
//   const AdminDashboardScreen({Key? key}) : super(key: key);
  
//   @override
//   Widget build(BuildContext context) {
//     return _AdminDashboardScreenContent();
//   }
// }

// class _AdminDashboardScreenContent extends StatefulWidget {
//   @override
//   _AdminDashboardScreenContentState createState() => _AdminDashboardScreenContentState();
// }

// class _AdminDashboardScreenContentState extends State<_AdminDashboardScreenContent> {
//   int _selectedIndex = 0;
//   AdminStatistics _stats = AdminStatistics(
//     totalUsers: 0,
//     activeUsers: 0,
//     newUsersToday: 0,
//     totalAdmins: 0,
//     totalBalance: 0,
//     totalTestsTaken: 0,
//     totalGamesPlayed: 0,
//     platformStats: PlatformStats(webUsers: 0, androidUsers: 0, iosUsers: 0, otherUsers: 0),
//     languageStats: LanguageStats(kazakhUsers: 0, russianUsers: 0, englishUsers: 0),
//     weeklyGrowth: [],
//   );
  
//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }
  
//   Future<void> _loadData() async {
//     final adminProvider = Provider.of<AdminProvider>(context, listen: false);
//     try {
//       await adminProvider.loadStatistics();
//       final statsData = adminProvider.statistics;
      
//       if (statsData != null) {
//         setState(() {
//           _stats = AdminStatistics(
//             totalUsers: statsData['totalUsers'] ?? 0,
//             activeUsers: statsData['activeUsers'] ?? 0,
//             newUsersToday: statsData['newUsersToday'] ?? 0,
//             totalAdmins: statsData['totalAdmins'] ?? 0,
//             totalBalance: statsData['totalBalance'] ?? 0,
//             totalTestsTaken: statsData['totalTestsTaken'] ?? 0,
//             totalGamesPlayed: statsData['totalGamesPlayed'] ?? 0,
//             platformStats: PlatformStats(
//               webUsers: statsData['platformStats']?['web'] ?? 0,
//               androidUsers: statsData['platformStats']?['android'] ?? 0,
//               iosUsers: statsData['platformStats']?['ios'] ?? 0,
//               otherUsers: statsData['platformStats']?['other'] ?? 0,
//             ),
//             languageStats: LanguageStats(
//               kazakhUsers: statsData['languageStats']?['kazakh'] ?? 0,
//               russianUsers: statsData['languageStats']?['russian'] ?? 0,
//               englishUsers: statsData['languageStats']?['english'] ?? 0,
//             ),
//             weeklyGrowth: (statsData['weeklyGrowth'] as List? ?? []).map((item) {
//             return GrowthData(
//             day: item['day'] ?? '',
//               newUsers: item['newUsers'] ?? 0,
//               activeUsers: item['activeUsers'] ?? 0,
//               testsTaken: item['testsTaken'] ?? 0,
//             );
//           }).toList(),
//           );
//         });
//       }
//     } catch (e) {
//       print('Ошибка загрузки статистики: $e');
//     }
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final authProvider = Provider.of<AuthProvider>(context);
    
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: _buildAppBar(context, theme, authProvider),
//       body: IndexedStack(
//         index: _selectedIndex,
//         children: [
//           _buildDashboardContent(context),
//           const AdminUsersScreen(),
//           const AdminStatisticsScreen(),
//           const AdminReportsScreen(),
//           const AdminSettingsScreen(),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(theme),
//       floatingActionButton: _selectedIndex == 0 ? _buildQuickActions(context) : null,
//     );
//   }
  
//   PreferredSizeWidget _buildAppBar(BuildContext context, ThemeData theme, AuthProvider authProvider) {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 2,
//       title: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: theme.primaryColor.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(
//               Icons.admin_panel_settings,
//               color: theme.primaryColor,
//               size: 28,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Melly Администраторы',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey[800],
//                 ),
//               ),
//               Text(
//                 '${authProvider.user?['email'] ?? 'Администратор'}',
//                 style: TextStyle(
//                   fontSize: 12,
//                   color: Colors.grey[600],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//       actions: [
//         _buildNotificationButton(),
//         _buildProfileMenu(context, authProvider),
//       ],
//     );
//   }
  
//   Widget _buildNotificationButton() {
//     return Stack(
//       children: [
//         IconButton(
//           icon: Icon(Icons.notifications_outlined, color: Colors.grey[700]),
//           onPressed: () {},
//         ),
//         Positioned(
//           right: 8,
//           top: 8,
//           child: Container(
//             padding: const EdgeInsets.all(2),
//             decoration: BoxDecoration(
//               color: Colors.red,
//               borderRadius: BorderRadius.circular(6),
//             ),
//             constraints: const BoxConstraints(
//               minWidth: 12,
//               minHeight: 12,
//             ),
//             child: const Text(
//               '3',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 8,
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
  
//   Widget _buildProfileMenu(BuildContext context, AuthProvider authProvider) {
//     return PopupMenuButton<String>(
//       icon: CircleAvatar(
//         backgroundColor: Colors.blue[100],
//         child: Text(
//           authProvider.user?['username']?.toString().substring(0, 1).toUpperCase() ?? 'A',
//           style: const TextStyle(color: Colors.blue),
//         ),
//       ),
//       onSelected: (value) {
//         if (value == 'logout') {
//           authProvider.logout();
//           Navigator.pushReplacementNamed(context, '/login');
//         }
//       },
//       itemBuilder: (context) => [
//         PopupMenuItem(
//           value: 'profile',
//           child: Row(
//             children: const [
//               Icon(Icons.person, size: 20),
//               SizedBox(width: 8),
//               Text('Профиль'),
//             ],
//           ),
//         ),
//         PopupMenuItem(
//           value: 'settings',
//           child: Row(
//             children: const [
//               Icon(Icons.settings, size: 20),
//               SizedBox(width: 8),
//               Text('Настройки'),
//             ],
//           ),
//         ),
//         const PopupMenuDivider(),
//         PopupMenuItem(
//           value: 'logout',
//           child: Row(
//             children: const [
//               Icon(Icons.logout, size: 20, color: Colors.red),
//               SizedBox(width: 8),
//               Text('Выйти', style: TextStyle(color: Colors.red)),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
  
//   Widget _buildDashboardContent(BuildContext context) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Сәлемдеме және жылдам статистика
//             _buildWelcomeSection(),
//             const SizedBox(height: 24),
            
//             // Негізгі статистика карточкалары
//             _buildStatsGrid(),
//             const SizedBox(height: 24),
            
//             // Графиктер бөлімі
//             _buildChartsSection(),
//             const SizedBox(height: 24),
            
//             // Соңғы әрекеттер
//             _buildRecentActivities(),
//             const SizedBox(height: 24),
            
//             // Жылдам басулар
//             _buildQuickAccess(),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildWelcomeSection() {
//     final now = DateTime.now();
//     final formatter = DateFormat('EEEE, d MMMM y', 'kk');
//     final greeting = _getGreeting(now.hour);
    
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       color: Colors.blue[50],
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     '$greeting, Администратор! 👋',
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blue,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     formatter.format(now),
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.blue[700],
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Бүгін сіздің жүйеңізде ${_stats.newUsersToday} жаңа пайдаланушы тіркелді',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey[700],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Icon(
//                 Icons.rocket_launch,
//                 size: 40,
//                 color: Colors.orange[400],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   String _getGreeting(int hour) {
//     if (hour < 12) return 'Қайырлы таң';
//     if (hour < 17) return 'Қайырлы күн';
//     return 'Қайырлы кеш';
//   }
  
//   Widget _buildStatsGrid() {
//     return GridView.count(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       crossAxisCount: 2,
//       childAspectRatio: 1.2,
//       crossAxisSpacing: 16,
//       mainAxisSpacing: 16,
//       children: [
//         _buildStatCard(
//           title: 'Барлық пайдаланушы',
//           value: _stats.totalUsers.toString(),
//           change: '+${_stats.newUsersToday} бүгін',
//           icon: Icons.people,
//           color: Colors.blue,
//           progress: _stats.userActivityRate,
//         ),
//         _buildStatCard(
//           title: 'Жалпы баланс',
//           value: _stats.formattedTotalBalance,
//           change: '+500 ⭐ соңғы аптада',
//           icon: Icons.account_balance_wallet,
//           color: Colors.green,
//         ),
//         _buildStatCard(
//           title: 'Тест аяқталды',
//           value: _stats.totalTestsTaken.toString(),
//           change: '+120 соңғы күнде',
//           icon: Icons.quiz,
//           color: Colors.purple,
//         ),
//         _buildStatCard(
//           title: 'Ойын ойналды',
//           value: _stats.totalGamesPlayed.toString(),
//           change: '+85 соңғы күнде',
//           icon: Icons.games,
//           color: Colors.orange,
//         ),
//       ],
//     );
//   }
  
//   Widget _buildStatCard({
//     required String title,
//     required String value,
//     required String change,
//     required IconData icon,
//     required Color color,
//     double? progress,
//   }) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: color.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Icon(icon, color: color, size: 24),
//                 ),
//                 if (progress != null)
//                   Text(
//                     '${progress.toStringAsFixed(1)}%',
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.bold,
//                       color: progress > 50 ? Colors.green : Colors.orange,
//                     ),
//                   ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey[600],
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               change,
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.green,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildChartsSection() {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Айлық өсу статистикасы',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 16),
//             SizedBox(
//               height: 200,
//               child: SfCartesianChart(
//                 primaryXAxis: CategoryAxis(),
//                 primaryYAxis: NumericAxis(
//                   labelFormat: '{value}',
//                   numberFormat: NumberFormat.compact(),
//                 ),
//                 series: <LineSeries<GrowthData, String>>[
//                   LineSeries<GrowthData, String>(
//                     dataSource: _stats.weeklyGrowth,
//                     xValueMapper: (GrowthData data, _) => data.day,
//                     yValueMapper: (GrowthData data, _) => data.newUsers,
//                     name: 'Жаңа пайдаланушылар',
//                     color: Colors.blue,
//                     width: 3,
//                     markerSettings: const MarkerSettings(isVisible: true),
//                   ),
//                   LineSeries<GrowthData, String>(
//                     dataSource: _stats.weeklyGrowth,
//                     xValueMapper: (GrowthData data, _) => data.day,
//                     yValueMapper: (GrowthData data, _) => data.activeUsers,
//                     name: 'Белсенді пайдаланушылар',
//                     color: Colors.green,
//                     width: 3,
//                     markerSettings: const MarkerSettings(isVisible: true),
//                   ),
//                 ],
//                 tooltipBehavior: TooltipBehavior(enable: true),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildRecentActivities() {
//     final activities = [
//       AdminActivity(
//         id: '1',
//         type: 'test',
//         title: 'Сарымсақ тесті',
//         description: 'Жаңа пайдаланушы тестті аяқтады',
//         points: 100,
//         timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
//       ),
//       AdminActivity(
//         id: '2',
//         type: 'game',
//         title: 'Сөз табу ойыны',
//         description: 'Пайдаланушы рекорд орнатты',
//         points: 200,
//         timestamp: DateTime.now().subtract(const Duration(hours: 2)),
//       ),
//       AdminActivity(
//         id: '3',
//         type: 'achievement',
//         title: 'Тұңғыш сыйлық',
//         description: 'Пайдаланушы алғашқы сыйлықты алды',
//         points: 500,
//         timestamp: DateTime.now().subtract(const Duration(hours: 5)),
//       ),
//     ];
    
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   'Соңғы әрекеттер',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 TextButton(
//                   onPressed: () {},
//                   child: const Text('Барлығын көру'),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             ...activities.map((activity) => _buildActivityItem(activity)).toList(),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildActivityItem(AdminActivity activity) {
//     return ListTile(
//       leading: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: activity.iconColor.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Icon(activity.icon, color: activity.iconColor, size: 20),
//       ),
//       title: Text(
//         activity.title,
//         style: const TextStyle(fontWeight: FontWeight.w500),
//       ),
//       subtitle: Text(
//         activity.description,
//         style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//       ),
//       trailing: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             '+${activity.points}',
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.orange,
//             ),
//           ),
//           Text(
//             DateFormat('HH:mm').format(activity.timestamp),
//             style: TextStyle(fontSize: 12, color: Colors.grey[500]),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildQuickAccess() {
//     final quickActions = [
//       {'icon': Icons.add, 'label': 'Жаңа пайдаланушы', 'color': Colors.blue},
//       {'icon': Icons.analytics, 'label': 'Есеп беру', 'color': Colors.green},
//       {'icon': Icons.settings, 'label': 'Баптаулар', 'color': Colors.purple},
//       {'icon': Icons.download, 'label': 'Экспорт', 'color': Colors.orange},
//     ];
    
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Жылдам басу',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Wrap(
//               spacing: 16,
//               runSpacing: 16,
//               children: quickActions.map((action) => _buildQuickActionItem(action)).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildQuickActionItem(Map<String, dynamic> action) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         width: 100,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: (action['color'] as Color).withOpacity(0.1),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: (action['color'] as Color).withOpacity(0.2)),
//         ),
//         child: Column(
//           children: [
//             Icon(action['icon'], color: action['color'], size: 24),
//             const SizedBox(height: 8),
//             Text(
//               action['label'],
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.grey[700],
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildQuickActions(BuildContext context) {
//     return FloatingActionButton.extended(
//       onPressed: () {
//         showModalBottomSheet(
//           context: context,
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           builder: (context) => _buildQuickActionsSheet(context),
//         );
//       },
//       icon: const Icon(Icons.flash_on),
//       label: const Text('Жылдам әрекеттер'),
//       backgroundColor: Colors.blue,
//       foregroundColor: Colors.white,
//     );
//   }
  
//   Widget _buildQuickActionsSheet(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'Жылдам әрекеттер',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 20),
//           GridView.count(
//             shrinkWrap: true,
//             crossAxisCount: 3,
//             childAspectRatio: 1,
//             crossAxisSpacing: 10,
//             mainAxisSpacing: 10,
//             children: [
//               _buildQuickActionButton(Icons.person_add, 'Пайдаланушы қосу', Colors.blue),
//               _buildQuickActionButton(Icons.attach_money, 'Бонус беру', Colors.green),
//               _buildQuickActionButton(Icons.announcement, 'Хабарлама', Colors.orange),
//               _buildQuickActionButton(Icons.backup, 'Резервтік көшіру', Colors.purple),
//               _buildQuickActionButton(Icons.update, 'Жаңарту', Colors.teal),
//               _buildQuickActionButton(Icons.share, 'Бөлісу', Colors.pink),
//             ],
//           ),
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Жабу'),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildQuickActionButton(IconData icon, String label, Color color) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(icon, color: color, size: 24),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 10),
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }
  
//   Widget _buildBottomNavigationBar(ThemeData theme) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             spreadRadius: 1,
//           ),
//         ],
//       ),
//       child: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: (index) => setState(() => _selectedIndex = index),
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Colors.white,
//         selectedItemColor: theme.primaryColor,
//         unselectedItemColor: Colors.grey[600],
//         selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.dashboard),
//             label: 'Бақылау тақтасы',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.people),
//             label: 'Пайдаланушылар',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.analytics),
//             label: 'Статистика',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.description),
//             label: 'Есептер',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: 'Баптаулар',
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import '../../providers/admin_provider.dart';
import '../../providers/auth_provider.dart';
import 'admin_users_screen.dart';
import 'admin_statistics_screen.dart';
import 'admin_settings_screen.dart';
import 'admin_reports_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return _AdminDashboardScreenContent();
  }
}

class _AdminDashboardScreenContent extends StatefulWidget {
  @override
  _AdminDashboardScreenContentState createState() => _AdminDashboardScreenContentState();
}

class _AdminDashboardScreenContentState extends State<_AdminDashboardScreenContent> {
  int _selectedIndex = 0;
  
  @override
  void initState() {
    super.initState();
    _loadData();
  }
  
  Future<void> _loadData() async {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    try {
      await adminProvider.loadStatistics();
    } catch (e) {
      print('Ошибка загрузки статистики: $e');
    }
  }
  
  // Мәнді деректер
  List<Map<String, dynamic>> _getWeeklyGrowthData() {
    return [
      {'day': 'Дс', 'newUsers': 15, 'activeUsers': 120},
      {'day': 'Сс', 'newUsers': 22, 'activeUsers': 135},
      {'day': 'Ср', 'newUsers': 18, 'activeUsers': 128},
      {'day': 'Бс', 'newUsers': 25, 'activeUsers': 150},
      {'day': 'Жм', 'newUsers': 30, 'activeUsers': 165},
      {'day': 'Сн', 'newUsers': 28, 'activeUsers': 158},
      {'day': 'Жс', 'newUsers': 35, 'activeUsers': 180},
    ];
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(context, theme, authProvider),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildDashboardContent(context),
          const AdminUsersScreen(),
          const AdminStatisticsScreen(),
          const AdminReportsScreen(),
          const AdminSettingsScreen(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(theme),
      floatingActionButton: _selectedIndex == 0 ? _buildQuickActions(context) : null,
    );
  }
  
  PreferredSizeWidget _buildAppBar(BuildContext context, ThemeData theme, AuthProvider authProvider) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.admin_panel_settings,
              color: theme.primaryColor,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Melly Администраторы',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              Text(
                '${authProvider.user?['email'] ?? 'Администратор'}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        _buildNotificationButton(),
        _buildProfileMenu(context, authProvider),
      ],
    );
  }
  
  Widget _buildNotificationButton() {
    return Stack(
      children: [
        IconButton(
          icon: Icon(Icons.notifications_outlined, color: Colors.grey[700]),
          onPressed: () {},
        ),
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(6),
            ),
            constraints: const BoxConstraints(
              minWidth: 12,
              minHeight: 12,
            ),
            child: const Text(
              '3',
              style: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildProfileMenu(BuildContext context, AuthProvider authProvider) {
  return PopupMenuButton<String>(
    icon: CircleAvatar(
      backgroundColor: Colors.blue[100],
      child: Text(
        authProvider.user?['username']?.toString().substring(0, 1).toUpperCase() ?? 'A',
        style: const TextStyle(color: Colors.blue),
      ),
    ),
    onSelected: (value) {
      if (value == 'logout') {
        authProvider.logout();
        Navigator.pushReplacementNamed(context, '/login');
      }
    },
    itemBuilder: (context) => [
      PopupMenuItem(
        value: 'logout',
        child: Row(
          children: const [
            Icon(Icons.logout, size: 20, color: Colors.red),
            SizedBox(width: 8),
            Text('Шығу', style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    ],
  );
}
  
  Widget _buildDashboardContent(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, adminProvider, child) {
        final stats = adminProvider.statistics ?? {};
        final weeklyGrowth = _getWeeklyGrowthData();
        
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Сәлемдеме және жылдам статистика
                _buildWelcomeSection(stats),
                const SizedBox(height: 20),
                
                // Негізгі статистика карточкалары
                _buildStatsGrid(stats),
                const SizedBox(height: 20),
                
                // Графиктер бөлімі
                _buildChartsSection(weeklyGrowth),
                const SizedBox(height: 20),
                
                // Соңғы әрекеттер
                _buildRecentActivities(),
                const SizedBox(height: 20),
                
                // Жылдам басулар
                _buildQuickAccess(),
                
                // Бос орын
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildWelcomeSection(Map<String, dynamic> stats) {
    final now = DateTime.now();
    final formatter = DateFormat('EEEE, d MMMM y', 'kk');
    final greeting = _getGreeting(now.hour);
    final newUsersToday = stats['newUsersToday'] ?? 15;
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: Colors.blue[50],
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$greeting, Администратор! 👋',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatter.format(now),
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blue[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Бүгін сіздің жүйеңізде $newUsersToday жаңа пайдаланушы тіркелді',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.rocket_launch,
                size: 36,
                color: Colors.orange[400],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  String _getGreeting(int hour) {
    if (hour < 12) return 'Қайырлы таң';
    if (hour < 17) return 'Қайырлы күн';
    return 'Қайырлы кеш';
  }
  
  Widget _buildStatsGrid(Map<String, dynamic> stats) {
    final totalUsers = stats['totalUsers'] ?? 1250;
    final newUsersToday = stats['newUsersToday'] ?? 15;
    final totalTestsTaken = stats['totalTestsTaken'] ?? 5680;
    final totalGamesPlayed = stats['totalGamesPlayed'] ?? 8920;
    final totalBalance = stats['totalBalance'] ?? 125000;
    
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.1,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildStatCard(
          title: 'Барлық пайдаланушы',
          value: NumberFormat.decimalPattern().format(totalUsers),
          change: '+$newUsersToday бүгін',
          icon: Icons.people,
          color: Colors.blue,
        ),
        _buildStatCard(
          title: 'Жалпы баланс',
          value: NumberFormat.decimalPattern().format(totalBalance),
          change: '+500 ⭐ соңғы аптада',
          icon: Icons.account_balance_wallet,
          color: Colors.green,
        ),
        _buildStatCard(
          title: 'Тест аяқталды',
          value: NumberFormat.decimalPattern().format(totalTestsTaken),
          change: '+120 соңғы күнде',
          icon: Icons.quiz,
          color: Colors.purple,
        ),
        _buildStatCard(
          title: 'Ойын ойналды',
          value: NumberFormat.decimalPattern().format(totalGamesPlayed),
          change: '+85 соңғы күнде',
          icon: Icons.games,
          color: Colors.orange,
        ),
      ],
    );
  }
  
  Widget _buildStatCard({
    required String title,
    required String value,
    required String change,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              change,
              style: TextStyle(
                fontSize: 11,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildChartsSection(List<Map<String, dynamic>> weeklyGrowth) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Соңғы апталық өсу статистикасы',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: SfCartesianChart(
                primaryXAxis: CategoryAxis(
                  labelRotation: 0,
                  labelStyle: const TextStyle(fontSize: 10),
                ),
                primaryYAxis: NumericAxis(
                  labelFormat: '{value}',
                  labelStyle: const TextStyle(fontSize: 10),
                  numberFormat: NumberFormat.compact(),
                ),
                legend: Legend(
                  isVisible: true,
                  position: LegendPosition.bottom,
                  textStyle: const TextStyle(fontSize: 12),
                ),
                series: <CartesianSeries>[
                  LineSeries<Map<String, dynamic>, String>(
                    dataSource: weeklyGrowth,
                    xValueMapper: (data, _) => data['day']?.toString() ?? '',
                    yValueMapper: (data, _) => data['newUsers'] ?? 0,
                    name: 'Жаңа пайдаланушылар',
                    color: Colors.blue,
                    width: 2,
                    markerSettings: const MarkerSettings(
                      isVisible: true,
                      shape: DataMarkerType.circle,
                      height: 6,
                      width: 6,
                    ),
                  ),
                  LineSeries<Map<String, dynamic>, String>(
                    dataSource: weeklyGrowth,
                    xValueMapper: (data, _) => data['day']?.toString() ?? '',
                    yValueMapper: (data, _) => data['activeUsers'] ?? 0,
                    name: 'Белсенді пайдаланушылар',
                    color: Colors.green,
                    width: 2,
                    markerSettings: const MarkerSettings(
                      isVisible: true,
                      shape: DataMarkerType.circle,
                      height: 6,
                      width: 6,
                    ),
                  ),
                ],
                tooltipBehavior: TooltipBehavior(enable: true),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildRecentActivities() {
    final activities = [
      {
        'icon': Icons.quiz,
        'iconColor': Colors.purple,
        'title': 'Сарымсақ тесті',
        'description': 'Жаңа пайдаланушы тестті аяқтады',
        'points': 100,
        'time': '30 минут бұрын',
      },
      {
        'icon': Icons.games,
        'iconColor': Colors.orange,
        'title': 'Сөз табу ойыны',
        'description': 'Пайдаланушы рекорд орнатты',
        'points': 200,
        'time': '2 сағат бұрын',
      },
      {
        'icon': Icons.emoji_events,
        'iconColor': Colors.green,
        'title': 'Тұңғыш сыйлық',
        'description': 'Пайдаланушы алғашқы сыйлықты алды',
        'points': 500,
        'time': '5 сағат бұрын',
      },
    ];
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Соңғы әрекеттер',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Барлығын көру',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: activities.map((activity) => _buildActivityItem(activity)).toList(),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActivityItem(Map<String, dynamic> activity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        leading: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: activity['iconColor'].withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            activity['icon'],
            color: activity['iconColor'],
            size: 18,
          ),
        ),
        title: Text(
          activity['title'],
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          activity['description'],
          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '+${activity['points']}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            Text(
              activity['time'],
              style: TextStyle(fontSize: 10, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildQuickAccess() {
    final quickActions = [
      {'icon': Icons.add, 'label': 'Жаңа пайдаланушы', 'color': Colors.blue},
      {'icon': Icons.analytics, 'label': 'Есеп беру', 'color': Colors.green},
      {'icon': Icons.settings, 'label': 'Баптаулар', 'color': Colors.purple},
      {'icon': Icons.download, 'label': 'Экспорт', 'color': Colors.orange},
    ];
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Жылдам басу',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: quickActions.map((action) => _buildQuickActionItem(action)).toList(),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildQuickActionItem(Map<String, dynamic> action) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: action['color'].withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: action['color'].withOpacity(0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(action['icon'], color: action['color'], size: 20),
            const SizedBox(height: 6),
            Text(
              action['label'],
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildQuickActions(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          isScrollControlled: true,
          builder: (context) => _buildQuickActionsSheet(context),
        );
      },
      icon: const Icon(Icons.flash_on, size: 20),
      label: const Text('Жылдам әрекеттер', style: TextStyle(fontSize: 13)),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    );
  }
  
  Widget _buildQuickActionsSheet(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Жылдам әрекеттер',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            childAspectRatio: 1,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: [
              _buildQuickActionButton(Icons.person_add, 'Пайдаланушы қосу', Colors.blue),
              _buildQuickActionButton(Icons.attach_money, 'Бонус беру', Colors.green),
              _buildQuickActionButton(Icons.announcement, 'Хабарлама', Colors.orange),
              _buildQuickActionButton(Icons.backup, 'Резервтік көшіру', Colors.purple),
              _buildQuickActionButton(Icons.update, 'Жаңарту', Colors.teal),
              _buildQuickActionButton(Icons.share, 'Бөлісу', Colors.pink),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[200],
                foregroundColor: Colors.grey[800],
              ),
              child: const Text('Жабу'),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
  
  Widget _buildQuickActionButton(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 9),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
  
  Widget _buildBottomNavigationBar(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: theme.primaryColor,
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard, size: 22),
            label: 'Бақылау тақтасы',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people, size: 22),
            label: 'Пайдаланушылар',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics, size: 22),
            label: 'Статистика',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description, size: 22),
            label: 'Есептер',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, size: 22),
            label: 'Баптаулар',
          ),
        ],
      ),
    );
  }
}