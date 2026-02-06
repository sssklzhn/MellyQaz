// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/admin_provider.dart';

// class AdminStatisticsScreen extends StatefulWidget {
//   const AdminStatisticsScreen({Key? key}) : super(key: key);
  
//   @override
//   _AdminStatisticsScreenState createState() => _AdminStatisticsScreenState();
// }

// class _AdminStatisticsScreenState extends State<AdminStatisticsScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final provider = Provider.of<AdminProvider>(context, listen: false);
//       provider.loadStatistics();
//     });
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<AdminProvider>(context);
//     final stats = provider.statistics;
    
//     return Scaffold(
//       body: provider.isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : stats == null
//               ? const Center(
//                   child: Text('Статистика жоқ'),
//                 )
//               : SingleChildScrollView(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       // Общая статистика
//                       Card(
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Column(
//                             children: [
//                               const Text(
//                                 'Жалпы статистика',
//                                 style: TextStyle(
//                                   fontSize: 24,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 20),
//                               GridView.count(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 crossAxisCount: 2,
//                                 childAspectRatio: 1.5,
//                                 crossAxisSpacing: 10,
//                                 mainAxisSpacing: 10,
//                                 children: [
//                                   _buildStatCard(
//                                     title: 'Барлық пайдаланушы',
//                                     value: stats['totalUsers'].toString(),
//                                     icon: Icons.people,
//                                     color: Colors.blue,
//                                   ),
//                                   _buildStatCard(
//                                     title: 'Белсенді пайдаланушы',
//                                     value: stats['activeUsers'].toString(),
//                                     icon: Icons.person,
//                                     color: Colors.green,
//                                   ),
//                                   _buildStatCard(
//                                     title: 'Администраторлар',
//                                     value: stats['admins'].toString(),
//                                     icon: Icons.admin_panel_settings,
//                                     color: Colors.purple,
//                                   ),
//                                   _buildStatCard(
//                                     title: 'Бүгін тіркелгендер',
//                                     value: stats['newUsersToday'].toString(),
//                                     icon: Icons.person_add,
//                                     color: Colors.orange,
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
                      
//                       const SizedBox(height: 20),
                      
//                       // Финансовая статистика
//                       Card(
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Column(
//                             children: [
//                               const Text(
//                                 'Қаржылық статистика',
//                                 style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 16),
//                               _buildBalanceCard(
//                                 title: 'Жалпы баланс',
//                                 amount: stats['totalBalance'] ?? 0,
//                                 icon: Icons.account_balance_wallet,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
                      
//                       const SizedBox(height: 20),
                      
//                       // Дополнительная информация
//                       Card(
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'Қосымша ақпарат',
//                                 style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 16),
//                               _buildInfoTile(
//                                 icon: Icons.info,
//                                 title: 'Деректер соңғы рет жаңартылды',
//                                 subtitle: 'Бірнеше секунд бұрын',
//                               ),
//                               _buildInfoTile(
//                                 icon: Icons.refresh,
//                                 title: 'Жаңарту',
//                                 subtitle: 'Статистика әр 5 минут сайын жаңартылады',
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           provider.loadStatistics();
//         },
//         child: const Icon(Icons.refresh),
//         tooltip: 'Жаңарту',
//       ),
//     );
//   }
  
//   Widget _buildStatCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required Color color,
//   }) {
//     return Card(
//       color: color.withOpacity(0.1),
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 40, color: color),
//             const SizedBox(height: 8),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: color.withOpacity(0.8),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildBalanceCard({
//     required String title,
//     required dynamic amount,
//     required IconData icon,
//   }) {
//     return ListTile(
//       leading: Icon(icon, size: 40, color: Colors.amber),
//       title: Text(title),
//       trailing: Text(
//         '$amount балл',
//         style: const TextStyle(
//           fontSize: 24,
//           fontWeight: FontWeight.bold,
//           color: Colors.amber,
//         ),
//       ),
//     );
//   }
  
//   Widget _buildInfoTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//   }) {
//     return ListTile(
//       leading: Icon(icon),
//       title: Text(title),
//       subtitle: Text(subtitle),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin_provider.dart';

class AdminStatisticsScreen extends StatefulWidget {
  const AdminStatisticsScreen({Key? key}) : super(key: key);
  
  @override
  _AdminStatisticsScreenState createState() => _AdminStatisticsScreenState();
}

class _AdminStatisticsScreenState extends State<AdminStatisticsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      provider.loadStatistics();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);
    final stats = provider.statistics;
    
    return Scaffold(
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : stats == null
              ? const Center(
                  child: Text('Статистика жоқ'),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Общая статистика
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
  const Text(
    'Жалпы статистика',
    style: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
  ),
  const SizedBox(height: 20),
  
  // ОГРАНИЧИВАЕМ ВЫСОТУ GridView
  SizedBox(
    height: 400, // Фиксированная высота
    child: GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.5,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: [
        _buildStatCard(
          title: 'Пайдаланушылар',
          value: stats['totalUsers'].toString(),
          icon: Icons.people,
          color: const Color.fromARGB(255, 0, 140, 255),
        ),
        _buildStatCard(
          title: 'Онлайн',
          value: stats['activeUsers'].toString(),
          icon: Icons.person,
          color: const Color.fromARGB(255, 12, 116, 15),
        ),
        _buildStatCard(
          title: 'Администраторлар',
          value: stats['admins'].toString(),
          icon: Icons.admin_panel_settings,
          color: const Color.fromARGB(255, 139, 4, 163),
        ),
        _buildStatCard(
          title: 'Бүгін тіркелгендер',
          value: stats['newUsersToday'].toString(),
          icon: Icons.person_add,
          color: const Color.fromARGB(255, 116, 69, 0),
        ),
      ],
    ),
  ),
],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Финансовая статистика
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              const Text(
                                'Қаржылық статистика',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              _buildBalanceCard(
                                title: 'Жалпы баланс',
                                amount: stats['totalBalance'] ?? 0,
                                icon: Icons.account_balance_wallet,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Дополнительная информация
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Қосымша ақпарат',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              _buildInfoTile(
                                icon: Icons.info,
                                title: 'Деректер соңғы рет жаңартылды',
                                subtitle: 'Бірнеше секунд бұрын',
                              ),
                              _buildInfoTile(
                                icon: Icons.refresh,
                                title: 'Жаңарту',
                                subtitle: 'Статистика әр 5 минут сайын жаңартылады',
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // ДОБАВЛЕНО: Отступ для FAB
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          provider.loadStatistics();
        },
        child: const Icon(Icons.refresh),
        tooltip: 'Жаңарту',
      ),
    );
  }
  
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: color),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color.withOpacity(0.8),
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildBalanceCard({
    required String title,
    required dynamic amount,
    required IconData icon,
  }) {
    return ListTile(
      leading: Icon(icon, size: 40, color: Colors.amber),
      title: Text(title),
      trailing: Text(
        '$amount балл',
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.amber,
        ),
      ),
    );
  }
  
  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}