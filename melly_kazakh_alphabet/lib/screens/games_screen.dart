// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'game_detail_screen.dart';
// import '../providers/game_provider.dart';
// import '../providers/language_provider.dart';

// class GamesScreen extends StatefulWidget {
//   const GamesScreen({Key? key}) : super(key: key);
  
//   @override
//   _GamesScreenState createState() => _GamesScreenState();
// }

// class _GamesScreenState extends State<GamesScreen> {
//   late Future<void> _loadingFuture;
  
//   @override
//   void initState() {
//     super.initState();
//     _loadingFuture = _loadGames();
//   }
  
//   Future<void> _loadGames() async {
//     try {
//       final gameProvider = Provider.of<GameProvider>(context, listen: false);
//       final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
      
//       print('🎮 Игры загружаются... Язык: ${languageProvider.language}');
      
//       await gameProvider.fetchGames(languageProvider.language);
      
//       print('✅ Игры загружены. Количество: ${gameProvider.games.length}');
      
//     } catch (e) {
//       print('❌ Ошибка загрузки игр: $e');
//     }
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final gameProvider = Provider.of<GameProvider>(context);
//     final languageProvider = Provider.of<LanguageProvider>(context);
//     final isKazakh = languageProvider.language == 'kazakh';
    
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           isKazakh ? '🎮 Ойындар' : '🎮 Игры',
//           style: const TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             letterSpacing: 1.2,
//           ),
//         ),
//         centerTitle: true,
//         elevation: 4,
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh, color: Colors.white),
//             onPressed: _loadGames,
//             tooltip: isKazakh ? 'Жаңарту' : 'Обновить',
//           ),
//         ],
//       ),
//       body: FutureBuilder(
//         future: _loadingFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return _buildLoadingState(isKazakh);
//           }
          
//           final games = gameProvider.games
//               .where((game) => game['language'] == languageProvider.language)
//               .toList();
          
//           if (games.isEmpty) {
//             return _buildEmptyState(isKazakh);
//           }
          
//           return _buildGamesList(games, isKazakh);
//         },
//       ),
//     );
//   }
  
//   Widget _buildLoadingState(bool isKazakh) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const CircularProgressIndicator(
//             valueColor: AlwaysStoppedAnimation<Color>(Colors.purple),
//             strokeWidth: 3,
//           ),
//           const SizedBox(height: 20),
//           Text(
//             isKazakh ? '🎲 Ойындар дайындалуда...' : '🎲 Игры готовятся...',
//             style: const TextStyle(
//               fontSize: 18,
//               color: Colors.purple,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             isKazakh ? 'Біраз күте тұрыңыз!' : 'Пожалуйста, подождите!',
//             style: const TextStyle(
//               fontSize: 14,
//               color: Colors.grey,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildEmptyState(bool isKazakh) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.games_outlined,
//             size: 100,
//             color: Colors.grey[300],
//           ),
//           const SizedBox(height: 20),
//           Text(
//             isKazakh ? '🎯 Ойындар табылмады' : '🎯 Игры не найдены',
//             style: const TextStyle(
//               fontSize: 22,
//               color: Colors.grey,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 40),
//             child: Text(
//               isKazakh 
//                   ? 'Қайта жүктеу үшін төмендегі батырманы басыңыз'
//                   : 'Нажмите кнопку ниже для перезагрузки',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 15,
//                 color: Colors.grey[600],
//               ),
//             ),
//           ),
//           const SizedBox(height: 30),
//           ElevatedButton.icon(
//             onPressed: _loadGames,
//             icon: const Icon(Icons.refresh),
//             label: Text(isKazakh ? 'Қайта жүктеу' : 'Перезагрузить'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.purple,
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               elevation: 3,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildGamesList(List<dynamic> games, bool isKazakh) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             Colors.purple.shade50,
//             Colors.blue.shade50,
//             Colors.green.shade50,
//           ],
//         ),
//       ),
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Text(
//               isKazakh 
//                   ? '🔥 ${games.length} ойын табылды!' 
//                   : '🔥 Найдено ${games.length} игр!',
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.purple,
//               ),
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               itemCount: games.length,
//               itemBuilder: (context, index) {
//                 final game = games[index];
//                 return _buildGameCard(context, game, index, isKazakh);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildGameCard(BuildContext context, Map<String, dynamic> game, int index, bool isKazakh) {
//     final icon = _getGameIcon(game['type']);
//     final color = Color(game['color']);
//     final difficulty = game['difficulty'];
//     final difficultyText = _getDifficultyText(difficulty, isKazakh);
//     final difficultyColor = _getDifficultyColor(difficulty);
//     final timeLimit = game['timeLimit'];
//     final points = game['points'];
    
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.3),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Card(
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(20),
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => GameDetailScreen(gameId: game['_id']),
//               ),
//             );
//           },
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Номер игры
//                 Container(
//                   width: 40,
//                   height: 40,
//                   decoration: BoxDecoration(
//                     color: color.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Center(
//                     child: Text(
//                       '${index + 1}',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: color,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 15),
                
//                 // Иконка игры
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(icon, color: color, size: 28),
//                 ),
//                 const SizedBox(width: 15),
                
//                 // Информация об игре
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               isKazakh 
//                                   ? (game['title']?['kazakh']?.toString() ?? 'Ойын')
//                                   : (game['title']?['russian']?.toString() ?? 'Игра'),
//                               style: const TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.black87,
//                               ),
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                           Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: difficultyColor.withOpacity(0.2),
//                               borderRadius: BorderRadius.circular(8),
//                               border: Border.all(color: difficultyColor.withOpacity(0.3)),
//                             ),
//                             child: Text(
//                               difficultyText,
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.bold,
//                                 color: difficultyColor,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
                      
//                       const SizedBox(height: 6),
                      
//                       Text(
//                         isKazakh
//                             ? (game['description']?['kazakh']?.toString() ?? '')
//                             : (game['description']?['russian']?.toString() ?? ''),
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey[700],
//                           height: 1.4,
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
                      
//                       const SizedBox(height: 12),
                      
//                       Row(
//                         children: [
//                           if (timeLimit != null)
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                               decoration: BoxDecoration(
//                                 color: Colors.blue.shade50,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Icon(Icons.timer, size: 14, color: Colors.blue.shade700),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '$timeLimit сек',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w500,
//                                       color: Colors.blue.shade700,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
                          
//                           const SizedBox(width: 8),
                          
//                           if (points != null)
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                               decoration: BoxDecoration(
//                                 color: Colors.green.shade50,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Icon(Icons.star, size: 14, color: Colors.green.shade700),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '$points балл',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w500,
//                                       color: Colors.green.shade700,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
                          
//                           const Spacer(),
                          
//                           Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: Colors.grey.shade100,
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   _getTypeIcon(game['type']),
//                                   size: 14,
//                                   color: Colors.grey.shade600,
//                                 ),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   _getTypeText(game['type'], isKazakh),
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
                      
//                       const SizedBox(height: 8),
                      
//                       Container(
//                         height: 4,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(2),
//                           gradient: LinearGradient(
//                             colors: [
//                               color.withOpacity(0.8),
//                               color.withOpacity(0.4),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
                
//                 const SizedBox(width: 10),
                
//                 // Стрелка
//                 Icon(
//                   Icons.chevron_right,
//                   color: Colors.grey.shade400,
//                   size: 24,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
  
//   IconData _getGameIcon(String type) {
//     switch (type) {
//       case 'memory': return Icons.memory;
//       case 'quiz': return Icons.quiz;
//       case 'matching': return Icons.link;
//       case 'word': return Icons.spellcheck;
//       case 'find_word': return Icons.search;
//       case 'sound': return Icons.hearing;
//       case 'puzzle': return Icons.extension;
//       case 'chain': return Icons.account_tree;
//       case 'typing': return Icons.keyboard;
//       case 'vocabulary': return Icons.menu_book;
//       case 'mirror': return Icons.flip;
//       case 'race': return Icons.directions_run;
//       case 'maze': return Icons.explore;
//       case '3d': return Icons.threed_rotation;
//       default: return Icons.games;
//     }
//   }
  
//   Color _getGameColor(String type) {
//     switch (type) {
//       case 'memory': return Colors.purple;
//       case 'quiz': return Colors.blue;
//       case 'matching': return Colors.green;
//       case 'word': return Colors.orange;
//       case 'find_word': return Colors.red;
//       case 'sound': return Colors.teal;
//       case 'puzzle': return Colors.deepPurple;
//       case 'chain': return Colors.amber;
//       case 'typing': return Colors.brown;
//       case 'vocabulary': return Colors.indigo;
//       case 'mirror': return Colors.cyan;
//       case 'race': return Colors.lightGreen;
//       case 'maze': return Colors.deepOrange;
//       case '3d': return Colors.lime;
//       default: return Colors.grey;
//     }
//   }
  
//   String _getDifficultyText(String difficulty, bool isKazakh) {
//     if (isKazakh) {
//       switch (difficulty) {
//         case 'easy': return 'Оңай';
//         case 'medium': return 'Орташа';
//         case 'hard': return 'Қиын';
//         default: return difficulty;
//       }
//     } else {
//       switch (difficulty) {
//         case 'easy': return 'Легкий';
//         case 'medium': return 'Средний';
//         case 'hard': return 'Сложный';
//         default: return difficulty;
//       }
//     }
//   }
  
//   Color _getDifficultyColor(String difficulty) {
//     switch (difficulty) {
//       case 'easy': return Colors.green;
//       case 'medium': return Colors.orange;
//       case 'hard': return Colors.red;
//       default: return Colors.grey;
//     }
//   }
  
//   IconData _getTypeIcon(String type) {
//     switch (type) {
//       case 'memory': return Icons.memory;
//       case 'quiz': return Icons.question_answer;
//       case 'matching': return Icons.compare_arrows;
//       case 'word': return Icons.text_fields;
//       case 'find_word': return Icons.find_in_page;
//       case 'sound': return Icons.volume_up;
//       case 'puzzle': return Icons.extension;
//       case 'chain': return Icons.loop;
//       case 'typing': return Icons.keyboard_hide;
//       case 'vocabulary': return Icons.book;
//       case 'mirror': return Icons.refresh;
//       case 'race': return Icons.timer;
//       case 'maze': return Icons.map;
//       case '3d': return Icons.visibility;
//       default: return Icons.casino;
//     }
//   }
  
//   String _getTypeText(String type, bool isKazakh) {
//     if (isKazakh) {
//       switch (type) {
//         case 'memory': return 'Есте сақтау';
//         case 'quiz': return 'Тест';
//         case 'matching': return 'Сәйкестендіру';
//         case 'word': return 'Сөз';
//         case 'find_word': return 'Сөз табу';
//         case 'sound': return 'Дыбыс';
//         case 'puzzle': return 'Баспалдақ';
//         case 'chain': return 'Тізбек';
//         case 'typing': return 'Тезу';
//         case 'vocabulary': return 'Сөздік';
//         case 'mirror': return 'Айна';
//         case 'race': return 'Жарыс';
//         case 'maze': return 'Лабиринт';
//         case '3d': return 'Көлемдік';
//         default: return 'Ойын';
//       }
//     } else {
//       switch (type) {
//         case 'memory': return 'Память';
//         case 'quiz': return 'Тест';
//         case 'matching': return 'Сопоставление';
//         case 'word': return 'Слова';
//         case 'find_word': return 'Найди слово';
//         case 'sound': return 'Звук';
//         case 'puzzle': return 'Головоломка';
//         case 'chain': return 'Цепочка';
//         case 'typing': return 'Печать';
//         case 'vocabulary': return 'Словарь';
//         case 'mirror': return 'Зеркало';
//         case 'race': return 'Гонка';
//         case 'maze': return 'Лабиринт';
//         case '3d': return '3D';
//         default: return 'Игра';
//       }
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'game_detail_screen.dart';
import '../providers/game_provider.dart';
import '../providers/language_provider.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({Key? key}) : super(key: key);
  
  @override
  _GamesScreenState createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  late Future<void> _loadingFuture;
  
  @override
  void initState() {
    super.initState();
    _loadingFuture = _loadGames();
  }
  
  Future<void> _loadGames() async {
    try {
      final gameProvider = Provider.of<GameProvider>(context, listen: false);
      final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
      
      print('🎮 Игры загружаются... Язык: ${languageProvider.language}');
      
      await gameProvider.fetchGames(languageProvider.language);
      
      print('✅ Игры загружены. Количество: ${gameProvider.games.length}');
      
    } catch (e) {
      print('❌ Ошибка загрузки игр: $e');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isKazakh = languageProvider.language == 'kazakh';
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isKazakh ? '🎮 Ойындар' : '🎮 Игры',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 4,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadGames,
            tooltip: isKazakh ? 'Жаңарту' : 'Обновить',
          ),
        ],
      ),
      body: FutureBuilder(
        future: _loadingFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildLoadingState(isKazakh);
          }
          
          final games = gameProvider.games
              .where((game) => game['language'] == languageProvider.language)
              .toList();
          
          if (games.isEmpty) {
            return _buildEmptyState(isKazakh);
          }
          
          return _buildGamesList(games, isKazakh);
        },
      ),
    );
  }
  
  Widget _buildLoadingState(bool isKazakh) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.purple),
            strokeWidth: 3,
          ),
          const SizedBox(height: 20),
          Text(
            isKazakh ? '🎲 Ойындар дайындалуда...' : '🎲 Игры готовятся...',
            style: const TextStyle(
              fontSize: 18,
              color: Colors.purple,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            isKazakh ? 'Біраз күте тұрыңыз!' : 'Пожалуйста, подождите!',
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildEmptyState(bool isKazakh) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.games_outlined,
            size: 100,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 20),
          Text(
            isKazakh ? '🎯 Ойындар табылмады' : '🎯 Игры не найдены',
            style: const TextStyle(
              fontSize: 22,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              isKazakh 
                  ? 'Қайта жүктеу үшін төмендегі батырманы басыңыз'
                  : 'Нажмите кнопку ниже для перезагрузки',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: _loadGames,
            icon: const Icon(Icons.refresh),
            label: Text(isKazakh ? 'Қайта жүктеу' : 'Перезагрузить'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 3,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildGamesList(List<dynamic> games, bool isKazakh) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              Colors.blue.shade50,
              Colors.green.shade50,
            ],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                isKazakh 
                    ? '🔥 ${games.length} ойын табылды!' 
                    : '🔥 Найдено ${games.length} игр!',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
            ),
            
            // Игры карточкалары
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: games.length,
              itemBuilder: (context, index) {
                final game = games[index];
                return _buildGameCard(context, game, index, isKazakh);
              },
            ),
            
            // Бос орын
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
  
  Widget _buildGameCard(BuildContext context, Map<String, dynamic> game, int index, bool isKazakh) {
    final icon = _getGameIcon(game['type']);
    final color = _getGameColor(game['type']);
    final difficulty = game['difficulty'];
    final difficultyText = _getDifficultyText(difficulty, isKazakh);
    final difficultyColor = _getDifficultyColor(difficulty);
    final timeLimit = game['timeLimit'];
    final points = game['points'];
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      constraints: const BoxConstraints(
        minHeight: 140, // Минимальная высота карточки
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GameDetailScreen(gameId: game['_id']),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Номер игры
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    
                    // Иконка игры
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 28),
                    ),
                    const SizedBox(width: 15),
                    
                    // Информация об игре
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  isKazakh 
                                      ? (game['title']?['kazakh']?.toString() ?? 'Ойын')
                                      : (game['title']?['russian']?.toString() ?? 'Игра'),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: difficultyColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: difficultyColor.withOpacity(0.3)),
                                ),
                                child: Text(
                                  difficultyText,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: difficultyColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 6),
                          
                          Text(
                            isKazakh
                                ? (game['description']?['kazakh']?.toString() ?? '')
                                : (game['description']?['russian']?.toString() ?? ''),
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                              height: 1.4,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(width: 10),
                    
                    // Стрелка
                    Icon(
                      Icons.chevron_right,
                      color: Colors.grey.shade400,
                      size: 24,
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                Row(
                  children: [
                    if (timeLimit != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.timer, size: 14, color: Colors.blue.shade700),
                            const SizedBox(width: 4),
                            Text(
                              '$timeLimit сек',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.blue.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    
                    const SizedBox(width: 8),
                    
                    if (points != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, size: 14, color: Colors.green.shade700),
                            const SizedBox(width: 4),
                            Text(
                              '$points балл',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.green.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    
                    const Spacer(),
                    
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _getTypeIcon(game['type']),
                            size: 14,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _getTypeText(game['type'], isKazakh),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    gradient: LinearGradient(
                      colors: [
                        color.withOpacity(0.8),
                        color.withOpacity(0.4),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  IconData _getGameIcon(String type) {
    switch (type) {
      case 'memory': return Icons.memory;
      case 'quiz': return Icons.quiz;
      case 'matching': return Icons.link;
      case 'word': return Icons.spellcheck;
      case 'find_word': return Icons.search;
      case 'sound': return Icons.hearing;
      case 'puzzle': return Icons.extension;
      case 'chain': return Icons.account_tree;
      case 'typing': return Icons.keyboard;
      case 'vocabulary': return Icons.menu_book;
      case 'mirror': return Icons.flip;
      case 'race': return Icons.directions_run;
      case 'maze': return Icons.explore;
      case '3d': return Icons.threed_rotation;
      default: return Icons.games;
    }
  }
  
  Color _getGameColor(String type) {
    switch (type) {
      case 'memory': return Colors.purple;
      case 'quiz': return Colors.blue;
      case 'matching': return Colors.green;
      case 'word': return Colors.orange;
      case 'find_word': return Colors.red;
      case 'sound': return Colors.teal;
      case 'puzzle': return Colors.deepPurple;
      case 'chain': return Colors.amber;
      case 'typing': return Colors.brown;
      case 'vocabulary': return Colors.indigo;
      case 'mirror': return Colors.cyan;
      case 'race': return Colors.lightGreen;
      case 'maze': return Colors.deepOrange;
      case '3d': return Colors.lime;
      default: return Colors.grey;
    }
  }
  
  String _getDifficultyText(String difficulty, bool isKazakh) {
    if (isKazakh) {
      switch (difficulty) {
        case 'easy': return 'Оңай';
        case 'medium': return 'Орташа';
        case 'hard': return 'Қиын';
        default: return difficulty;
      }
    } else {
      switch (difficulty) {
        case 'easy': return 'Легкий';
        case 'medium': return 'Средний';
        case 'hard': return 'Сложный';
        default: return difficulty;
      }
    }
  }
  
  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'easy': return Colors.green;
      case 'medium': return Colors.orange;
      case 'hard': return Colors.red;
      default: return Colors.grey;
    }
  }
  
  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'memory': return Icons.memory;
      case 'quiz': return Icons.question_answer;
      case 'matching': return Icons.compare_arrows;
      case 'word': return Icons.text_fields;
      case 'find_word': return Icons.find_in_page;
      case 'sound': return Icons.volume_up;
      case 'puzzle': return Icons.extension;
      case 'chain': return Icons.loop;
      case 'typing': return Icons.keyboard_hide;
      case 'vocabulary': return Icons.book;
      case 'mirror': return Icons.refresh;
      case 'race': return Icons.timer;
      case 'maze': return Icons.map;
      case '3d': return Icons.visibility;
      default: return Icons.casino;
    }
  }
  
  String _getTypeText(String type, bool isKazakh) {
    if (isKazakh) {
      switch (type) {
        case 'memory': return 'Есте сақтау';
        case 'quiz': return 'Тест';
        case 'matching': return 'Сәйкестендіру';
        case 'word': return 'Сөз';
        case 'find_word': return 'Сөз табу';
        case 'sound': return 'Дыбыс';
        case 'puzzle': return 'Баспалдақ';
        case 'chain': return 'Тізбек';
        case 'typing': return 'Тезу';
        case 'vocabulary': return 'Сөздік';
        case 'mirror': return 'Айна';
        case 'race': return 'Жарыс';
        case 'maze': return 'Лабиринт';
        case '3d': return 'Көлемдік';
        default: return 'Ойын';
      }
    } else {
      switch (type) {
        case 'memory': return 'Память';
        case 'quiz': return 'Тест';
        case 'matching': return 'Сопоставление';
        case 'word': return 'Слова';
        case 'find_word': return 'Найди слово';
        case 'sound': return 'Звук';
        case 'puzzle': return 'Головоломка';
        case 'chain': return 'Цепочка';
        case 'typing': return 'Печать';
        case 'vocabulary': return 'Словарь';
        case 'mirror': return 'Зеркало';
        case 'race': return 'Гонка';
        case 'maze': return 'Лабиринт';
        case '3d': return '3D';
        default: return 'Игра';
      }
    }
  }
}