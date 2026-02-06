// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/admin_provider.dart';
// import '../../models/user_model.dart';
// import 'admin_user_detail_screen.dart';

// class AdminUsersScreen extends StatefulWidget {
//   const AdminUsersScreen({Key? key}) : super(key: key);
  
//   @override
//   _AdminUsersScreenState createState() => _AdminUsersScreenState();
// }

// class _AdminUsersScreenState extends State<AdminUsersScreen> {
//   final TextEditingController _searchController = TextEditingController();
  
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadUsers();
//     });
//   }
  
//   Future<void> _loadUsers() async {
//     final provider = Provider.of<AdminProvider>(context, listen: false);
//     await provider.loadUsers();
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<AdminProvider>(context);
    
//     return Scaffold(
//       body: Column(
//         children: [
//           // Поисковая строка
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               controller: _searchController,
//               decoration: InputDecoration(
//                 labelText: 'Пайдаланушыны іздеу',
//                 hintText: 'Аты немесе email енгізіңіз...',
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.clear),
//                   onPressed: () {
//                     _searchController.clear();
//                     provider.loadUsers(search: '');
//                   },
//                 ),
//               ),
//               onChanged: (value) {
//                 if (value.length >= 2) {
//                   provider.searchUsers(value);
//                 } else if (value.isEmpty) {
//                   provider.loadUsers(search: '');
//                 }
//               },
//             ),
//           ),
          
//           // Статистика
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Row(
//               children: [
//                 Chip(
//                   label: Text('Барлығы: ${provider.totalUsers}'),
//                   backgroundColor: Colors.blue[100],
//                 ),
//                 const SizedBox(width: 8),
//                 Chip(
//                   label: Text('Белсенді: ${provider.users.where((u) => u.isActive).length}'),
//                   backgroundColor: Colors.green[100],
//                 ),
//                 const SizedBox(width: 8),
//                 Chip(
//                   label: Text('Админ: ${provider.users.where((u) => u.role == 'admin').length}'),
//                   backgroundColor: Colors.purple[100],
//                 ),
//               ],
//             ),
//           ),
          
//           // Список пользователей
//           Expanded(
//             child: provider.isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : provider.users.isEmpty
//                     ? const Center(
//                         child: Text('Пайдаланушылар табылмады'),
//                       )
//                     : ListView.builder(
//                         itemCount: provider.users.length,
//                         itemBuilder: (context, index) {
//                           final user = provider.users[index];
//                           return _buildUserCard(user);
//                         },
//                       ),
//           ),
          
//           // Пагинация
//           if (provider.totalPages > 1)
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   IconButton(
//                     icon: const Icon(Icons.arrow_back),
//                     onPressed: provider.currentPage > 1
//                         ? () {
//                             provider.loadUsers(page: provider.currentPage - 1);
//                           }
//                         : null,
//                   ),
//                   Text(
//                     '${provider.currentPage} / ${provider.totalPages}',
//                     style: const TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.arrow_forward),
//                     onPressed: provider.currentPage < provider.totalPages
//                         ? () {
//                             provider.loadUsers(page: provider.currentPage + 1);
//                           }
//                         : null,
//                   ),
//                 ],
//               ),
//             ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildUserCard(User user) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: user.role == 'admin' 
//               ? Colors.purple 
//               : (user.isActive ? Colors.blue : Colors.grey),
//           child: Text(
//             user.username[0].toUpperCase(),
//             style: const TextStyle(color: Colors.white),
//           ),
//         ),
//         title: Text(user.username),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(user.email),
//             Row(
//               children: [
//                 Chip(
//                   label: Text(user.role == 'admin' ? 'Админ' : 'Пайдаланушы'),
//                   backgroundColor: user.role == 'admin' 
//                       ? Colors.purple.withOpacity(0.2)
//                       : Colors.blue.withOpacity(0.2),
//                   labelStyle: TextStyle(
//                     color: user.role == 'admin' ? Colors.purple : Colors.blue,
//                   ),
//                 ),
//                 const SizedBox(width: 4),
//                 Chip(
//                   label: Text('${user.balance} балл'),
//                   backgroundColor: Colors.amber.withOpacity(0.2),
//                 ),
//                 if (!user.isActive)
//                   const SizedBox(width: 4),
//                 if (!user.isActive)
//                   Chip(
//                     label: const Text('Блокталған'),
//                     backgroundColor: Colors.red.withOpacity(0.2),
//                     labelStyle: const TextStyle(color: Colors.red),
//                   ),
//               ],
//             ),
//           ],
//         ),
//         trailing: const Icon(Icons.arrow_forward_ios),
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => AdminUserDetailScreen(user: user),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// lib/screens/admin/admin_users_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin_provider.dart';
import '../../models/user_model.dart';
import 'admin_user_detail_screen.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({Key? key}) : super(key: key);
  
  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUsers();
    });
  }
  
  Future<void> _loadUsers() async {
    final provider = Provider.of<AdminProvider>(context, listen: false);
    await provider.loadUsers();
  }
  
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Пайдаланушылар басқаруы'),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context),
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _exportUsers(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Керемет дизайнды іздеу және сүзгілер
          _buildEnhancedSearchAndFilters(context, provider),
          
          // Статистика чиптері
          _buildStatsChips(provider),
          
          // Пайдаланушылар кестесі
          Expanded(
            child: provider.isLoading
                ? _buildLoadingShimmer()
                : provider.users.isEmpty
                    ? _buildEmptyState()
                    : _buildUsersList(provider),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddUserDialog(context),
        child: const Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
  
  Widget _buildEnhancedSearchAndFilters(BuildContext context, AdminProvider provider) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Column(
        children: [
          // Іздеу жолағы
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Пайдаланушыны іздеу...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.tune, size: 20),
                  onPressed: () => _showAdvancedSearch(context),
                ),
              ),
              onChanged: (value) {
                if (value.length >= 2) {
                  provider.searchUsers(value);
                } else if (value.isEmpty) {
                  provider.loadUsers(search: '');
                }
              },
            ),
          ),
          const SizedBox(height: 8),
          
          // Жылдам сүзгілер
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('Барлығы', provider),
                const SizedBox(width: 6),
                _buildFilterChip('Активті', provider),
                const SizedBox(width: 6),
                _buildFilterChip('Админдар', provider),
                const SizedBox(width: 6),
                _buildFilterChip('Жаңа', provider),
                const SizedBox(width: 6),
                _buildFilterChip('Көп балл', provider),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatsChips(AdminProvider provider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Chip(
              label: Text('Барлығы: ${provider.totalUsers}'),
              backgroundColor: Colors.blue[100],
              labelStyle: const TextStyle(fontSize: 12),
            ),
            const SizedBox(width: 6),
            Chip(
              label: Text('Белсенді: ${provider.users.where((u) => u.isActive).length}'),
              backgroundColor: Colors.green[100],
              labelStyle: const TextStyle(fontSize: 12),
            ),
            const SizedBox(width: 6),
            Chip(
              label: Text('Админ: ${provider.users.where((u) => u.role == 'admin').length}'),
              backgroundColor: Colors.purple[100],
              labelStyle: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildLoadingShimmer() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: List.generate(5, (index) => _buildShimmerCard()),
        ),
      ),
    );
  }
  
  Widget _buildShimmerCard() {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 80,
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    height: 16,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 120,
                    height: 12,
                    color: Colors.grey[300],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 16),
            const Text(
              'Пайдаланушылар табылмады',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Пайдаланушылар тізімі бос немесе сүзгілерге сәйкес келмейді',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadUsers,
              child: const Text('Қайта жүктеу'),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildUsersList(AdminProvider provider) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: provider.users.map((user) => _buildUserCard(user, provider)).toList(),
        ),
      ),
    );
  }
  
  Widget _buildUserCard(User user, AdminProvider provider) {
    return GestureDetector(
      onTap: () => _navigateToUserDetail(user, context),
      child: Card(
        margin: const EdgeInsets.only(bottom: 10),
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Аватар
              _buildUserAvatar(user),
              const SizedBox(width: 12),
              
              // Ақпарат
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          user.username,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _buildUserActions(user, context, provider),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.email,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    
                    // Чиптер
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildRoleChip(user),
                          const SizedBox(width: 4),
                          _buildStatusChip(user),
                          const SizedBox(width: 4),
                          _buildBalanceChip(user),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildUserAvatar(User user) {
    return Stack(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: user.role == 'admin' 
                ? Colors.purple[100]
                : Colors.blue[100],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              user.username.isNotEmpty ? user.username[0].toUpperCase() : '?',
              style: TextStyle(
                fontSize: 18,
                color: user.role == 'admin' ? Colors.purple : Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        if (!user.isActive)
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.white, width: 1),
              ),
              child: const Icon(
                Icons.block,
                size: 10,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
  
  Widget _buildRoleChip(User user) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: user.role == 'admin' 
            ? Colors.purple.withOpacity(0.1)
            : Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: user.role == 'admin' 
              ? Colors.purple.withOpacity(0.3)
              : Colors.blue.withOpacity(0.3),
          width: 0.5,
        ),
      ),
      child: Text(
        user.role == 'admin' ? 'Админ' : 'Пайдаланушы',
        style: TextStyle(
          fontSize: 10,
          color: user.role == 'admin' ? Colors.purple : Colors.blue,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
  
  Widget _buildStatusChip(User user) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: user.isActive 
            ? Colors.green.withOpacity(0.1)
            : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: user.isActive 
              ? Colors.green.withOpacity(0.3)
              : Colors.red.withOpacity(0.3),
          width: 0.5,
        ),
      ),
      child: Text(
        user.isActive ? 'Белсенді' : 'Блокталған',
        style: TextStyle(
          fontSize: 10,
          color: user.isActive ? Colors.green : Colors.red,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
  
  Widget _buildBalanceChip(User user) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: Colors.amber.withOpacity(0.3),
          width: 0.5,
        ),
      ),
      child: Text(
        '${user.balance} балл',
        style: const TextStyle(
          fontSize: 10,
          color: Colors.amber,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
  
  Widget _buildUserActions(User user, BuildContext context, AdminProvider provider) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert, size: 20, color: Colors.grey[600]),
      onSelected: (value) {
        _handleUserAction(value, user, context, provider);
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit, size: 16),
              SizedBox(width: 8),
              Text('Өңдеу'),
            ],
          ),
        ),
        PopupMenuItem(
          value: user.isActive ? 'block' : 'unblock',
          child: Row(
            children: [
              Icon(
                user.isActive ? Icons.block : Icons.check_circle,
                size: 16,
                color: user.isActive ? Colors.red : Colors.green,
              ),
              const SizedBox(width: 8),
              Text(user.isActive ? 'Блоктау' : 'Блоктан шығару'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'balance',
          child: Row(
            children: [
              Icon(Icons.attach_money, size: 16),
              SizedBox(width: 8),
              Text('Баланс беру'),
            ],
          ),
        ),
      ],
    );
  }
  
  void _handleUserAction(String action, User user, BuildContext context, AdminProvider provider) {
    switch (action) {
      case 'edit':
        _navigateToUserDetail(user, context);
        break;
      case 'block':
        provider.toggleUserStatus(user.id, false);
        break;
      case 'unblock':
        provider.toggleUserStatus(user.id, true);
        break;
      case 'balance':
        _showAddBalanceDialog(user, context);
        break;
    }
  }
  
  void _navigateToUserDetail(User user, BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminUserDetailScreen(user: user),
      ),
    );
  }
  
  void _showFilterDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Сүзгілер',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Фильтры будут здесь
            const Text('Сүзгілер әзірленуде...', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Жабу'),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
  
  void _showAdvancedSearch(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Кеңейтілген іздеу',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // Расширенный поиск будет здесь
              const Text('Кеңейтілген іздеу әзірленуде...', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Жабу'),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
  
  void _exportUsers() {
    // Экспорт функциясы
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Пайдаланушылар экспортталуда...'),
        duration: Duration(seconds: 2),
      ),
    );
  }
  
  void _showAddUserDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Жаңа пайдаланушы',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text('Жаңа пайдаланушы қосу әзірленуде...', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Жабу'),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
  
  void _showAddBalanceDialog(User user, BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${user.username} балансын өзгерту',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text('Баланс өзгерту әзірленуде...', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Жабу'),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildFilterChip(String label, AdminProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}