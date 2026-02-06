// // lib/screens/admin/admin_user_detail_screen.dart
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/admin_provider.dart';
// import '../../models/user_model.dart';

// class AdminUserDetailScreen extends StatefulWidget {
//   final User user;
  
//   const AdminUserDetailScreen({Key? key, required this.user}) : super(key: key);
  
//   @override
//   _AdminUserDetailScreenState createState() => _AdminUserDetailScreenState();
// }

// class _AdminUserDetailScreenState extends State<AdminUserDetailScreen> {
//   late User _currentUser; // ИСПРАВЛЕНО: используем локальную переменную
//   final TextEditingController _balanceController = TextEditingController();
//   String _selectedAction = 'add';
  
//   @override
//   void initState() {
//     super.initState();
//     _currentUser = widget.user; // Копируем пользователя
//     _balanceController.text = '100';
//   }
  
//   @override
//   void dispose() {
//     _balanceController.dispose();
//     super.dispose();
//   }
  
//   Future<void> _updateBalance() async {
//     if (_balanceController.text.isEmpty) return;
    
//     final amount = int.tryParse(_balanceController.text);
//     if (amount == null || amount <= 0) return;
    
//     try {
//       final provider = Provider.of<AdminProvider>(context, listen: false);
//       await provider.updateUserBalance(_currentUser.id, amount, _selectedAction);
      
//       // Обновляем локального пользователя
//       setState(() {
//         // Получаем обновленного пользователя из провайдера
//         final updatedUser = provider.users.firstWhere(
//           (user) => user.id == _currentUser.id,
//           orElse: () => _currentUser,
//         );
//         _currentUser = updatedUser;
//       });
      
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Баланс сәтті жаңартылды'),
//           backgroundColor: Colors.green,
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Қате: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
  
//   Future<void> _toggleUserStatus() async {
//     try {
//       final provider = Provider.of<AdminProvider>(context, listen: false);
//       await provider.toggleUserStatus(
//         _currentUser.id, 
//         !_currentUser.isActive,
//       );
      
//       // Обновляем локального пользователя
//       setState(() {
//         _currentUser = _currentUser.copyWith(isActive: !_currentUser.isActive);
//       });
      
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             _currentUser.isActive 
//                 ? 'Пайдаланушы блоктан шығарылды' 
//                 : 'Пайдаланушы блокталды'
//           ),
//           backgroundColor: Colors.green,
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Қате: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
  
//   Future<void> _changeUserRole() async {
//     final newRole = _currentUser.role == 'admin' ? 'user' : 'admin';
    
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Рөлді өзгерту'),
//         content: Text('"${_currentUser.username}" ${newRole == 'admin' ? 'админ' : 'пайдаланушы'} рөліне ауыстыруға сенімдісіз бе?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Болдырмау'),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               Navigator.pop(context);
//               try {
//                 final provider = Provider.of<AdminProvider>(context, listen: false);
//                 await provider.updateUserRole(_currentUser.id, newRole);
                
//                 // Обновляем локального пользователя
//                 setState(() {
//                   _currentUser = _currentUser.copyWith(role: newRole);
//                 });
                
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('Рөл сәтті өзгертілді'),
//                     backgroundColor: Colors.green,
//                   ),
//                 );
//               } catch (e) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text('Қате: $e'),
//                     backgroundColor: Colors.red,
//                   ),
//                 );
//               }
//             },
//             child: const Text('Өзгерту'),
//           ),
//         ],
//       ),
//     );
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(_currentUser.username),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: () {
//               // TODO: Добавить обновление данных
//             },
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Карточка пользователя
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         CircleAvatar(
//                           radius: 30,
//                           backgroundColor: _currentUser.role == 'admin' 
//                               ? Colors.purple 
//                               : Colors.blue,
//                           child: Text(
//                             _currentUser.username[0].toUpperCase(),
//                             style: const TextStyle(
//                               fontSize: 24,
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 _currentUser.username,
//                                 style: const TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Text(_currentUser.email),
//                               const SizedBox(height: 8),
//                               Wrap(
//                                 spacing: 8,
//                                 runSpacing: 4,
//                                 children: [
//                                   Chip(
//                                     label: Text(_currentUser.role == 'admin' ? 'Админ' : 'Пайдаланушы'),
//                                     backgroundColor: _currentUser.role == 'admin' 
//                                         ? Colors.purple.withOpacity(0.2)
//                                         : Colors.blue.withOpacity(0.2),
//                                   ),
//                                   Chip(
//                                     label: Text(_currentUser.isActive ? 'Белсенді' : 'Блокталған'),
//                                     backgroundColor: _currentUser.isActive 
//                                         ? Colors.green.withOpacity(0.2)
//                                         : Colors.red.withOpacity(0.2),
//                                   ),
//                                   Chip(
//                                     label: Text(_currentUser.language == 'kazakh' ? 'Қазақша' : 'Русский'),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
                    
//                     const SizedBox(height: 20),
                    
//                     // Баланс
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           'Баланс:',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           '${_currentUser.balance} балл',
//                           style: const TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.amber,
//                           ),
//                         ),
//                       ],
//                     ),
                    
//                     const SizedBox(height: 20),
                    
//                     // Прогресс
//                     const Text(
//                       'Прогресс:',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     ..._currentUser.profileProgress.entries.map((entry) { // ИСПРАВЛЕНО: было progress
//                       return Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 4.0),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Text(_getProgressLabel(entry.key)),
//                             ),
//                             Text(
//                               '${entry.value}',
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   ],
//                 ),
//               ),
//             ),
            
//             const SizedBox(height: 20),
            
//             // Управление балансом
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Балансты басқару:',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
                    
//                     Row(
//                       children: [
//                         Expanded(
//                           child: DropdownButtonFormField<String>(
//                             value: _selectedAction,
//                             items: const [
//                               DropdownMenuItem(
//                                 value: 'add',
//                                 child: Text('Қосу'),
//                               ),
//                               DropdownMenuItem(
//                                 value: 'subtract',
//                                 child: Text('Азайту'),
//                               ),
//                               DropdownMenuItem(
//                                 value: 'set',
//                                 child: Text('Орнату'),
//                               ),
//                             ],
//                             onChanged: (value) {
//                               setState(() {
//                                 _selectedAction = value!;
//                               });
//                             },
//                             decoration: const InputDecoration(
//                               labelText: 'Әрекет',
//                               border: OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: TextFormField(
//                             controller: _balanceController,
//                             keyboardType: TextInputType.number,
//                             decoration: const InputDecoration(
//                               labelText: 'Сан',
//                               border: OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         ElevatedButton(
//                           onPressed: _updateBalance,
//                           child: const Text('Жіберу'),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
            
//             const SizedBox(height: 20),
            
//             // Действия с пользователем
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Әрекеттер:',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
                    
//                     Wrap(
//                       spacing: 10,
//                       runSpacing: 10,
//                       children: [
//                         ElevatedButton.icon(
//                           onPressed: _toggleUserStatus,
//                           icon: Icon(
//                             _currentUser.isActive 
//                                 ? Icons.block 
//                                 : Icons.check_circle,
//                           ),
//                           label: Text(
//                             _currentUser.isActive 
//                                 ? 'Блоктау' 
//                                 : 'Блоктан шығару',
//                           ),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: _currentUser.isActive 
//                                 ? Colors.red 
//                                 : Colors.green,
//                           ),
//                         ),
                        
//                         ElevatedButton.icon(
//                           onPressed: _changeUserRole,
//                           icon: const Icon(Icons.admin_panel_settings),
//                           label: Text(
//                             _currentUser.role == 'admin' 
//                                 ? 'Пайдаланушы ету' 
//                                 : 'Админ ету',
//                           ),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: _currentUser.role == 'admin' 
//                                 ? Colors.blue 
//                                 : Colors.purple,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
            
//             const SizedBox(height: 20),
            
//             // Информация
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Қосымша ақпарат:',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
                    
//                     ListTile(
//                       leading: const Icon(Icons.calendar_today),
//                       title: const Text('Тіркелген күні:'),
//                       subtitle: Text(
//                         '${_currentUser.createdAt.day}.${_currentUser.createdAt.month}.${_currentUser.createdAt.year}',
//                       ),
//                     ),
                    
//                     ListTile(
//                       leading: const Icon(Icons.login),
//                       title: const Text('Соңғы кіру:'),
//                       subtitle: Text(
//                         '${_currentUser.lastLogin.day}.${_currentUser.lastLogin.month}.${_currentUser.lastLogin.year}',
//                       ),
//                     ),
                    
//                     ListTile(
//                       leading: const Icon(Icons.palette),
//                       title: const Text('Тақырып:'),
//                       subtitle: Text(_currentUser.theme),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   String _getProgressLabel(String key) {
//     switch (key) {
//       case 'alphabetLearned':
//         return 'Оқылған әріптер:';
//       case 'testsCompleted':
//         return 'Аяқталған тесттер:';
//       case 'gamesPlayed':
//         return 'Ойналған ойындар:';
//       case 'totalScore':
//         return 'Жалпы ұпай:';
//       default:
//         return key;
//     }
//   }
// }
// lib/screens/admin/admin_user_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin_provider.dart';
import '../../models/user_model.dart';

class AdminUserDetailScreen extends StatefulWidget {
  final User user;
  
  const AdminUserDetailScreen({Key? key, required this.user}) : super(key: key);
  
  @override
  _AdminUserDetailScreenState createState() => _AdminUserDetailScreenState();
}

class _AdminUserDetailScreenState extends State<AdminUserDetailScreen> {
  late User _currentUser;
  final TextEditingController _balanceController = TextEditingController();
  String _selectedAction = 'add';
  bool _isLoading = false;
  
  @override
  void initState() {
    super.initState();
    _currentUser = widget.user;
    _balanceController.text = '100';
  }
  
  @override
  void dispose() {
    _balanceController.dispose();
    super.dispose();
  }
  
  Future<void> _updateBalance() async {
    if (_balanceController.text.isEmpty) return;
    
    final amount = int.tryParse(_balanceController.text);
    if (amount == null || amount <= 0) return;
    
    setState(() {
      _isLoading = true;
    });
    
    try {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      await provider.updateUserBalance(_currentUser.id, amount, _selectedAction);
      
      // Обновляем локального пользователя
      final updatedUser = provider.users.firstWhere(
        (user) => user.id == _currentUser.id,
        orElse: () => _currentUser,
      );
      
      setState(() {
        _currentUser = updatedUser;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Баланс сәтті жаңартылды'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Қате: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
  
  Future<void> _toggleUserStatus() async {
    setState(() {
      _isLoading = true;
    });
    
    try {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      await provider.toggleUserStatus(
        _currentUser.id, 
        !_currentUser.isActive,
      );
      
      // Обновляем локального пользователя
      setState(() {
        _currentUser = _currentUser.copyWith(isActive: !_currentUser.isActive);
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _currentUser.isActive 
                ? 'Пайдаланушы блоктан шығарылды' 
                : 'Пайдаланушы блокталды'
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Қате: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
  
  Future<void> _changeUserRole() async {
    final newRole = _currentUser.role == 'admin' ? 'user' : 'admin';
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Рөлді өзгерту'),
        content: Text('"${_currentUser.username}" ${newRole == 'admin' ? 'админ' : 'пайдаланушы'} рөліне ауыстыруға сенімдісіз бе?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Болдырмау'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              setState(() {
                _isLoading = true;
              });
              
              try {
                final provider = Provider.of<AdminProvider>(context, listen: false);
                await provider.updateUserRole(_currentUser.id, newRole);
                
                setState(() {
                  _currentUser = _currentUser.copyWith(role: newRole);
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Рөл сәтті өзгертілді'),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Қате: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              } finally {
                setState(() {
                  _isLoading = false;
                });
              }
            },
            child: const Text('Өзгерту'),
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentUser.username),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
              setState(() {
                _isLoading = true;
              });
              try {
                final provider = Provider.of<AdminProvider>(context, listen: false);
                await provider.loadUsers();
                final updatedUser = provider.users.firstWhere(
                  (user) => user.id == _currentUser.id,
                  orElse: () => _currentUser,
                );
                setState(() {
                  _currentUser = updatedUser;
                });
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Қате: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              } finally {
                setState(() {
                  _isLoading = false;
                });
              }
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Карточка пользователя
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: _currentUser.role == 'admin' 
                                    ? Colors.purple 
                                    : Colors.blue,
                                child: Text(
                                  _currentUser.username.isNotEmpty 
                                      ? _currentUser.username[0].toUpperCase()
                                      : '?',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _currentUser.username,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(_currentUser.email),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      children: [
                                        Chip(
                                          label: Text(_currentUser.role == 'admin' ? 'Админ' : 'Пайдаланушы'),
                                          backgroundColor: _currentUser.role == 'admin' 
                                              ? Colors.purple.withOpacity(0.2)
                                              : Colors.blue.withOpacity(0.2),
                                        ),
                                        Chip(
                                          label: Text(_currentUser.isActive ? 'Белсенді' : 'Блокталған'),
                                          backgroundColor: _currentUser.isActive 
                                              ? Colors.green.withOpacity(0.2)
                                              : Colors.red.withOpacity(0.2),
                                        ),
                                        Chip(
                                          label: Text(_currentUser.language == 'kazakh' ? 'Қазақша' : 'Русский'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Баланс
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Баланс:',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${_currentUser.balance} балл',
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber,
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Прогресс
                          const Text(
                            'Прогресс:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          
                          // Используем Map<String, int> напрямую
                          ..._currentUser.profileProgress.entries.map((entry) {
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      _getProgressLabel(entry.key),
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: _getProgressColor(entry.key),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '${entry.value}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Управление балансом
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Балансты басқару:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          
                          // Для мобильных устройств делаем вертикальную компоновку
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final isMobile = constraints.maxWidth < 600;
                              
                              if (isMobile) {
                                return Column(
                                  children: [
                                    DropdownButtonFormField<String>(
                                      value: _selectedAction,
                                      items: const [
                                        DropdownMenuItem(
                                          value: 'add',
                                          child: Text('Қосу'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'subtract',
                                          child: Text('Азайту'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'set',
                                          child: Text('Орнату'),
                                        ),
                                      ],
                                      onChanged: (value) {
                                        setState(() {
                                          _selectedAction = value!;
                                        });
                                      },
                                      decoration: const InputDecoration(
                                        labelText: 'Әрекет',
                                        border: OutlineInputBorder(),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                      ),
                                    ),
                                    
                                    const SizedBox(height: 10),
                                    
                                    TextFormField(
                                      controller: _balanceController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Сан',
                                        border: OutlineInputBorder(),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                      ),
                                    ),
                                    
                                    const SizedBox(height: 10),
                                    
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: _updateBalance,
                                        style: ElevatedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                        ),
                                        child: const Text('Жіберу'),
                                      ),
                                    ),
                                  ],
                                );
                              } else {
                                // Для планшетов и десктопов - горизонтальная
                                return Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: DropdownButtonFormField<String>(
                                        value: _selectedAction,
                                        items: const [
                                          DropdownMenuItem(
                                            value: 'add',
                                            child: Text('Қосу'),
                                          ),
                                          DropdownMenuItem(
                                            value: 'subtract',
                                            child: Text('Азайту'),
                                          ),
                                          DropdownMenuItem(
                                            value: 'set',
                                            child: Text('Орнату'),
                                          ),
                                        ],
                                        onChanged: (value) {
                                          setState(() {
                                            _selectedAction = value!;
                                          });
                                        },
                                        decoration: const InputDecoration(
                                          labelText: 'Әрекет',
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      flex: 2,
                                      child: TextFormField(
                                        controller: _balanceController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          labelText: 'Сан',
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      flex: 1,
                                      child: ElevatedButton(
                                        onPressed: _updateBalance,
                                        style: ElevatedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                        ),
                                        child: const Text('Жіберу'),
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Действия с пользователем
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Әрекеттер:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              ElevatedButton.icon(
                                onPressed: _toggleUserStatus,
                                icon: Icon(
                                  _currentUser.isActive 
                                      ? Icons.block 
                                      : Icons.check_circle,
                                ),
                                label: Text(
                                  _currentUser.isActive 
                                      ? 'Блоктау' 
                                      : 'Блоктан шығару',
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _currentUser.isActive 
                                      ? Colors.red 
                                      : Colors.green,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                ),
                              ),
                              
                              ElevatedButton.icon(
                                onPressed: _changeUserRole,
                                icon: const Icon(Icons.admin_panel_settings),
                                label: Text(
                                  _currentUser.role == 'admin' 
                                      ? 'Пайдаланушы ету' 
                                      : 'Админ ету',
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _currentUser.role == 'admin' 
                                      ? Colors.blue 
                                      : Colors.purple,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Информация
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Қосымша ақпарат:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          
                          Column(
                            children: [
                              _buildInfoItem(
                                icon: Icons.calendar_today,
                                title: 'Тіркелген күні:',
                                value: '${_currentUser.createdAt.day}.${_currentUser.createdAt.month}.${_currentUser.createdAt.year}',
                              ),
                              _buildInfoItem(
                                icon: Icons.login,
                                title: 'Соңғы кіру:',
                                value: '${_currentUser.lastLogin.day}.${_currentUser.lastLogin.month}.${_currentUser.lastLogin.year}',
                              ),
                              _buildInfoItem(
                                icon: Icons.palette,
                                title: 'Тақырып:',
                                value: _currentUser.theme,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Бос орын
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
  
  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  String _getProgressLabel(String key) {
    switch (key) {
      case 'alphabetLearned':
        return 'Оқылған әріптер:';
      case 'testsCompleted':
        return 'Аяқталған тесттер:';
      case 'gamesPlayed':
        return 'Ойналған ойындар:';
      case 'totalScore':
        return 'Жалпы ұпай:';
      default:
        return key;
    }
  }
  
  Color _getProgressColor(String key) {
    switch (key) {
      case 'alphabetLearned':
        return Colors.blue;
      case 'testsCompleted':
        return Colors.green;
      case 'gamesPlayed':
        return Colors.orange;
      case 'totalScore':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}