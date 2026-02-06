// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import '../providers/game_provider.dart';
// // import '../providers/language_provider.dart';
// // import '../services/api_service.dart';

// // class GameDetailScreen extends StatefulWidget {
// //   final String gameId;

// //   const GameDetailScreen({Key? key, required this.gameId}) : super(key: key);

// //   @override
// //   _GameDetailScreenState createState() => _GameDetailScreenState();
// // }

// // class _GameDetailScreenState extends State<GameDetailScreen> {
// //   late Future<Map<String, dynamic>> _gameFuture;
// //   final ApiService _apiService = ApiService();
// //   bool _isLoading = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _gameFuture = _fetchGameDetails();
// //   }

// //   Future<Map<String, dynamic>> _fetchGameDetails() async {
// //     try {
// //       // Сначала пытаемся получить из провайдера
// //       final gameProvider = Provider.of<GameProvider>(context, listen: false);
// //       final existingGame = gameProvider.games.firstWhere(
// //         (g) => g['_id'] == widget.gameId,
// //         orElse: () => {},
// //       );

// //       if (existingGame.isNotEmpty) {
// //         return existingGame;
// //       }

// //       // Если нет в провайдере, загружаем через API
// //       final game = await _apiService.getGameById(widget.gameId);
// //       return game;
// //     } catch (e) {
// //       throw Exception('Не удалось загрузить игру: $e');
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final languageProvider = Provider.of<LanguageProvider>(context);
// //     final strings = languageProvider.strings;
// //     final isKazakh = strings['language'] == 'kazakh';

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text(strings['gameDetails'] ?? 'Детали игры'),
// //       ),
// //       body: FutureBuilder<Map<String, dynamic>>(
// //         future: _gameFuture,
// //         builder: (context, snapshot) {
// //           if (snapshot.connectionState == ConnectionState.waiting) {
// //             return const Center(child: CircularProgressIndicator());
// //           }

// //           if (snapshot.hasError) {
// //             return Center(
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   const Icon(
// //                     Icons.error_outline,
// //                     size: 64,
// //                     color: Colors.red,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   Text(
// //                     'Ошибка: ${snapshot.error}',
// //                     textAlign: TextAlign.center,
// //                     style: const TextStyle(
// //                       fontSize: 18,
// //                       color: Colors.red,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 20),
// //                   ElevatedButton(
// //                     onPressed: () {
// //                       setState(() {
// //                         _gameFuture = _fetchGameDetails();
// //                       });
// //                     },
// //                     child: const Text('Повторить'),
// //                   ),
// //                 ],
// //               ),
// //             );
// //           }

// //           if (!snapshot.hasData || snapshot.data!.isEmpty) {
// //             return Center(
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   const Icon(
// //                     Icons.games_outlined,
// //                     size: 64,
// //                     color: Colors.grey,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   Text(
// //                     strings['gameNotFound'] ?? 'Игра не найдена',
// //                     style: const TextStyle(
// //                       fontSize: 18,
// //                       color: Colors.grey,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             );
// //           }

// //           final game = snapshot.data!;
// //           final gameType = game['type'] ?? 'game';
// //           final difficulty = game['difficulty'] ?? 'easy';
// //           final timeLimit = game['timeLimit'];
// //           final maxScore = game['maxScore'] ?? 100;

// //           return SingleChildScrollView(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 // Заголовок и описание
// //                 Card(
// //                   elevation: 4,
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(16),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           game['title'][isKazakh ? 'kazakh' : 'russian'] ?? 'Игра',
// //                           style: const TextStyle(
// //                             fontSize: 24,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         const SizedBox(height: 8),
// //                         if (game['description'] != null)
// //                           Text(
// //                             game['description'][isKazakh ? 'kazakh' : 'russian'] ?? '',
// //                             style: TextStyle(
// //                               fontSize: 16,
// //                               color: Colors.grey[700],
// //                               height: 1.4,
// //                             ),
// //                           ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 20),

// //                 // Детали игры
// //                 Card(
// //                   elevation: 2,
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(16),
// //                     child: Column(
// //                       children: [
// //                         _buildDetailRow(
// //                           icon: _getGameTypeIcon(gameType),
// //                           label: strings['gameType'] ?? 'Тип игры',
// //                           value: _getGameTypeText(gameType, strings),
// //                         ),
// //                         _buildDetailRow(
// //                           icon: _getDifficultyIcon(difficulty),
// //                           label: strings['difficulty'] ?? 'Сложность',
// //                           value: _getDifficultyText(difficulty, strings),
// //                           valueColor: _getDifficultyColor(difficulty),
// //                         ),
// //                         if (timeLimit != null)
// //                           _buildDetailRow(
// //                             icon: Icons.timer,
// //                             label: strings['timeLimit'] ?? 'Лимит времени',
// //                             value: '$timeLimit сек',
// //                           ),
// //                         _buildDetailRow(
// //                           icon: Icons.score,
// //                           label: strings['maxScore'] ?? 'Максимальный балл',
// //                           value: '$maxScore',
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 20),

// //                 // Инструкции
// //                 Card(
// //                   elevation: 2,
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(16),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           strings['howToPlay'] ?? 'Как играть:',
// //                           style: const TextStyle(
// //                             fontSize: 18,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         const SizedBox(height: 8),
// //                         ..._buildInstructions(gameType, strings),
// //                       ],
// //                     ),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 30),

// //                 // Кнопка начала игры
// //                 Center(
// //                   child: ElevatedButton(
// //                     onPressed: _isLoading
// //                         ? null
// //                         : () => _startGame(context, game),
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: _getGameTypeColor(gameType),
// //                       foregroundColor: Colors.white,
// //                       padding: const EdgeInsets.symmetric(
// //                         horizontal: 40,
// //                         vertical: 16,
// //                       ),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                     ),
// //                     child: _isLoading
// //                         ? const SizedBox(
// //                             height: 24,
// //                             width: 24,
// //                             child: CircularProgressIndicator(
// //                               strokeWidth: 2,
// //                               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
// //                             ),
// //                           )
// //                         : Text(
// //                             strings['startGame'] ?? 'НАЧАТЬ ИГРУ',
// //                             style: const TextStyle(
// //                               fontSize: 18,
// //                               fontWeight: FontWeight.bold,
// //                             ),
// //                           ),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 20),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }

// //   Widget _buildDetailRow({
// //     required IconData icon,
// //     required String label,
// //     required String value,
// //     Color? valueColor,
// //   }) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 8),
// //       child: Row(
// //         children: [
// //           Icon(icon, size: 24, color: Colors.grey[600]),
// //           const SizedBox(width: 12),
// //           Expanded(
// //             child: Text(
// //               label,
// //               style: const TextStyle(
// //                 fontSize: 16,
// //                 color: Colors.grey,
// //               ),
// //             ),
// //           ),
// //           Text(
// //             value,
// //             style: TextStyle(
// //               fontSize: 16,
// //               fontWeight: FontWeight.bold,
// //               color: valueColor ?? Colors.black,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   IconData _getGameTypeIcon(String type) {
// //     switch (type) {
// //       case 'memory':
// //         return Icons.memory;
// //       case 'quiz':
// //         return Icons.quiz;
// //       case 'matching':
// //         return Icons.link;
// //       case 'pronunciation':
// //         return Icons.mic;
// //       default:
// //         return Icons.games;
// //     }
// //   }

// //   Color _getGameTypeColor(String type) {
// //     switch (type) {
// //       case 'memory':
// //         return Colors.purple;
// //       case 'quiz':
// //         return Colors.blue;
// //       case 'matching':
// //         return Colors.green;
// //       case 'pronunciation':
// //         return Colors.orange;
// //       default:
// //         return Colors.grey;
// //     }
// //   }

// //   String _getGameTypeText(String type, Map<String, String> strings) {
// //     switch (type) {
// //       case 'memory':
// //         return strings['memoryGame'] ?? 'Игра на память';
// //       case 'quiz':
// //         return strings['quiz'] ?? 'Викторина';
// //       case 'matching':
// //         return strings['matchingGame'] ?? 'Сопоставление';
// //       case 'pronunciation':
// //         return strings['pronunciationGame'] ?? 'Произношение';
// //       default:
// //         return type;
// //     }
// //   }

// //   IconData _getDifficultyIcon(String difficulty) {
// //     switch (difficulty) {
// //       case 'easy':
// //         return Icons.sentiment_satisfied;
// //       case 'medium':
// //         return Icons.sentiment_neutral;
// //       case 'hard':
// //         return Icons.sentiment_dissatisfied;
// //       default:
// //         return Icons.help;
// //     }
// //   }

// //   Color _getDifficultyColor(String difficulty) {
// //     switch (difficulty) {
// //       case 'easy':
// //         return Colors.green;
// //       case 'medium':
// //         return Colors.orange;
// //       case 'hard':
// //         return Colors.red;
// //       default:
// //         return Colors.grey;
// //     }
// //   }

// //   String _getDifficultyText(String difficulty, Map<String, String> strings) {
// //     switch (difficulty) {
// //       case 'easy':
// //         return strings['easy'] ?? 'Легкий';
// //       case 'medium':
// //         return strings['medium'] ?? 'Средний';
// //       case 'hard':
// //         return strings['hard'] ?? 'Сложный';
// //       default:
// //         return difficulty;
// //     }
// //   }

// //   List<Widget> _buildInstructions(String gameType, Map<String, String> strings) {
// //     switch (gameType) {
// //       case 'memory':
// //         return [
// //           _buildInstructionItem('• ${strings['memoryRule1'] ?? 'Найдите пары одинаковых букв'}'),
// //           _buildInstructionItem('• ${strings['memoryRule2'] ?? 'Запоминайте расположение букв'}'),
// //           _buildInstructionItem('• ${strings['memoryRule3'] ?? 'Открывайте по две карточки за раз'}'),
// //         ];
// //       case 'quiz':
// //         return [
// //           _buildInstructionItem('• ${strings['quizRule1'] ?? 'Выберите правильный ответ из вариантов'}'),
// //           _buildInstructionItem('• ${strings['quizRule2'] ?? 'Каждый правильный ответ даёт баллы'}'),
// //           _buildInstructionItem('• ${strings['quizRule3'] ?? 'Внимательно читайте вопросы'}'),
// //         ];
// //       case 'matching':
// //         return [
// //           _buildInstructionItem('• ${strings['matchingRule1'] ?? 'Сопоставьте буквы с их произношением'}'),
// //           _buildInstructionItem('• ${strings['matchingRule2'] ?? 'Перетащите элемент к правильному ответу'}'),
// //           _buildInstructionItem('• ${strings['matchingRule3'] ?? 'Работайте быстро для получения бонусов'}'),
// //         ];
// //       case 'pronunciation':
// //         return [
// //           _buildInstructionItem('• ${strings['pronunciationRule1'] ?? 'Прослушайте произношение буквы'}'),
// //           _buildInstructionItem('• ${strings['pronunciationRule2'] ?? 'Повторите произношение'}'),
// //           _buildInstructionItem('• ${strings['pronunciationRule3'] ?? 'Используйте микрофон для записи'}'),
// //         ];
// //       default:
// //         return [
// //           _buildInstructionItem('• ${strings['gameRule1'] ?? 'Следуйте инструкциям на экране'}'),
// //           _buildInstructionItem('• ${strings['gameRule2'] ?? 'Старайтесь набрать максимальный балл'}'),
// //           _buildInstructionItem('• ${strings['gameRule3'] ?? 'Учитесь на ошибках'}'),
// //         ];
// //     }
// //   }

// //   Widget _buildInstructionItem(String text) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4),
// //       child: Text(
// //         text,
// //         style: const TextStyle(fontSize: 16),
// //       ),
// //     );
// //   }

// //   Future<void> _startGame(BuildContext context, Map<String, dynamic> game) async {
// //     setState(() {
// //       _isLoading = true;
// //     });

// //     try {
// //       // TODO: Навигация на экран игры
// //       await Future.delayed(const Duration(milliseconds: 500));
      
// //       // Временное сообщение
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text('Запуск игры: ${game['title'][strings['language'] == 'kazakh' ? 'kazakh' : 'russian']}'),
// //           backgroundColor: Colors.green,
// //         ),
// //       );
      
// //       // Позже добавим навигацию на конкретные экраны игр
// //       // Navigator.push(context, MaterialPageRoute(builder: (context) => GameScreen(game: game)));
// //     } finally {
// //       if (mounted) {
// //         setState(() {
// //           _isLoading = false;
// //         });
// //       }
// //     }
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/game_provider.dart';
// import '../providers/language_provider.dart';
// import '../services/api_service.dart';

// class GameDetailScreen extends StatefulWidget {
//   final String gameId;

//   const GameDetailScreen({Key? key, required this.gameId}) : super(key: key);

//   @override
//   _GameDetailScreenState createState() => _GameDetailScreenState();
// }

// class _GameDetailScreenState extends State<GameDetailScreen> {
//   late Future<Map<String, dynamic>> _gameFuture;
//   final ApiService _apiService = ApiService();
//   bool _isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     _gameFuture = _fetchGameDetails();
//   }

//   Future<Map<String, dynamic>> _fetchGameDetails() async {
//     try {
//       // Сначала пытаемся получить из провайдера
//       final gameProvider = Provider.of<GameProvider>(context, listen: false);
//       final existingGame = gameProvider.games.firstWhere(
//         (g) => g['_id'] == widget.gameId,
//         orElse: () => {},
//       );

//       if (existingGame.isNotEmpty) {
//         return existingGame;
//       }

//       // Если нет в провайдере, загружаем через API
//       final game = await _apiService.getGameById(widget.gameId);
//       return game;
//     } catch (e) {
//       throw Exception('Не удалось загрузить игру: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final languageProvider = Provider.of<LanguageProvider>(context);
//     final strings = languageProvider.strings;
//     final isKazakh = languageProvider.language == 'kazakh'; // Исправлено

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(strings['gameDetails'] ?? 'Детали игры'),
//       ),
//       body: FutureBuilder<Map<String, dynamic>>(
//         future: _gameFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (snapshot.hasError) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(
//                     Icons.error_outline,
//                     size: 64,
//                     color: Colors.red,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     'Ошибка: ${snapshot.error}',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: Colors.red,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: () {
//                       setState(() {
//                         _gameFuture = _fetchGameDetails();
//                       });
//                     },
//                     child: const Text('Повторить'),
//                   ),
//                 ],
//               ),
//             );
//           }

//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(
//                     Icons.games_outlined,
//                     size: 64,
//                     color: Colors.grey,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     strings['gameNotFound'] ?? 'Игра не найдена',
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           final game = snapshot.data!;
//           final gameType = game['type'] ?? 'game';
//           final difficulty = game['difficulty'] ?? 'easy';
//           final timeLimit = game['timeLimit'];
//           final maxScore = game['maxScore'] ?? 100;

//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Заголовок и описание
//                 Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           game['title'][isKazakh ? 'kazakh' : 'russian'] ?? 'Игра',
//                           style: const TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         if (game['description'] != null)
//                           Text(
//                             game['description'][isKazakh ? 'kazakh' : 'russian'] ?? '',
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: Colors.grey[700],
//                               height: 1.4,
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Детали игры
//                 Card(
//                   elevation: 2,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       children: [
//                         _buildDetailRow(
//                           icon: _getGameTypeIcon(gameType),
//                           label: strings['gameType'] ?? 'Тип игры',
//                           value: _getGameTypeText(gameType, strings),
//                         ),
//                         _buildDetailRow(
//                           icon: _getDifficultyIcon(difficulty),
//                           label: strings['difficulty'] ?? 'Сложность',
//                           value: _getDifficultyText(difficulty, strings),
//                           valueColor: _getDifficultyColor(difficulty),
//                         ),
//                         if (timeLimit != null)
//                           _buildDetailRow(
//                             icon: Icons.timer,
//                             label: strings['timeLimit'] ?? 'Лимит времени',
//                             value: '$timeLimit сек',
//                           ),
//                         _buildDetailRow(
//                           icon: Icons.score,
//                           label: strings['maxScore'] ?? 'Максимальный балл',
//                           value: '$maxScore',
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Инструкции
//                 Card(
//                   elevation: 2,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           strings['howToPlay'] ?? 'Как играть:',
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         ..._buildInstructions(gameType, strings),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 30),

//                 // Кнопка начала игры
//                 Center(
//                   child: ElevatedButton(
//                     onPressed: _isLoading
//                         ? null
//                         : () => _startGame(context, game),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: _getGameTypeColor(gameType),
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 40,
//                         vertical: 16,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: _isLoading
//                         ? const SizedBox(
//                             height: 24,
//                             width: 24,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                             ),
//                           )
//                         : Text(
//                             strings['startGame'] ?? 'НАЧАТЬ ИГРУ',
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildDetailRow({
//     required IconData icon,
//     required String label,
//     required String value,
//     Color? valueColor,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         children: [
//           Icon(icon, size: 24, color: Colors.grey[600]),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: valueColor ?? Colors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   IconData _getGameTypeIcon(String type) {
//     switch (type) {
//       case 'memory':
//         return Icons.memory;
//       case 'quiz':
//         return Icons.quiz;
//       case 'matching':
//         return Icons.link;
//       case 'pronunciation':
//         return Icons.mic;
//       default:
//         return Icons.games;
//     }
//   }

//   Color _getGameTypeColor(String type) {
//     switch (type) {
//       case 'memory':
//         return Colors.purple;
//       case 'quiz':
//         return Colors.blue;
//       case 'matching':
//         return Colors.green;
//       case 'pronunciation':
//         return Colors.orange;
//       default:
//         return Colors.grey;
//     }
//   }

//   String _getGameTypeText(String type, Map<String, String> strings) {
//     switch (type) {
//       case 'memory':
//         return strings['memoryGame'] ?? 'Игра на память';
//       case 'quiz':
//         return strings['quiz'] ?? 'Викторина';
//       case 'matching':
//         return strings['matchingGame'] ?? 'Сопоставление';
//       case 'pronunciation':
//         return strings['pronunciationGame'] ?? 'Произношение';
//       default:
//         return type;
//     }
//   }

//   IconData _getDifficultyIcon(String difficulty) {
//     switch (difficulty) {
//       case 'easy':
//         return Icons.sentiment_satisfied;
//       case 'medium':
//         return Icons.sentiment_neutral;
//       case 'hard':
//         return Icons.sentiment_dissatisfied;
//       default:
//         return Icons.help;
//     }
//   }

//   Color _getDifficultyColor(String difficulty) {
//     switch (difficulty) {
//       case 'easy':
//         return Colors.green;
//       case 'medium':
//         return Colors.orange;
//       case 'hard':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   String _getDifficultyText(String difficulty, Map<String, String> strings) {
//     switch (difficulty) {
//       case 'easy':
//         return strings['easy'] ?? 'Легкий';
//       case 'medium':
//         return strings['medium'] ?? 'Средний';
//       case 'hard':
//         return strings['hard'] ?? 'Сложный';
//       default:
//         return difficulty;
//     }
//   }

//   List<Widget> _buildInstructions(String gameType, Map<String, String> strings) {
//     switch (gameType) {
//       case 'memory':
//         return [
//           _buildInstructionItem('• ${strings['memoryRule1'] ?? 'Найдите пары одинаковых букв'}'),
//           _buildInstructionItem('• ${strings['memoryRule2'] ?? 'Запоминайте расположение букв'}'),
//           _buildInstructionItem('• ${strings['memoryRule3'] ?? 'Открывайте по две карточки за раз'}'),
//         ];
//       case 'quiz':
//         return [
//           _buildInstructionItem('• ${strings['quizRule1'] ?? 'Выберите правильный ответ из вариантов'}'),
//           _buildInstructionItem('• ${strings['quizRule2'] ?? 'Каждый правильный ответ даёт баллы'}'),
//           _buildInstructionItem('• ${strings['quizRule3'] ?? 'Внимательно читайте вопросы'}'),
//         ];
//       case 'matching':
//         return [
//           _buildInstructionItem('• ${strings['matchingRule1'] ?? 'Сопоставьте буквы с их произношением'}'),
//           _buildInstructionItem('• ${strings['matchingRule2'] ?? 'Перетащите элемент к правильному ответу'}'),
//           _buildInstructionItem('• ${strings['matchingRule3'] ?? 'Работайте быстро для получения бонусов'}'),
//         ];
//       case 'pronunciation':
//         return [
//           _buildInstructionItem('• ${strings['pronunciationRule1'] ?? 'Прослушайте произношение буквы'}'),
//           _buildInstructionItem('• ${strings['pronunciationRule2'] ?? 'Повторите произношение'}'),
//           _buildInstructionItem('• ${strings['pronunciationRule3'] ?? 'Используйте микрофон для записи'}'),
//         ];
//       default:
//         return [
//           _buildInstructionItem('• ${strings['gameRule1'] ?? 'Следуйте инструкциям на экране'}'),
//           _buildInstructionItem('• ${strings['gameRule2'] ?? 'Старайтесь набрать максимальный балл'}'),
//           _buildInstructionItem('• ${strings['gameRule3'] ?? 'Учитесь на ошибках'}'),
//         ];
//     }
//   }

//   Widget _buildInstructionItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Text(
//         text,
//         style: const TextStyle(fontSize: 16),
//       ),
//     );
//   }

//   Future<void> _startGame(BuildContext context, Map<String, dynamic> game) async {
//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
//       final isKazakh = languageProvider.language == 'kazakh'; // Исправлено
      
//       // Временное сообщение
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Запуск игры: ${game['title'][isKazakh ? 'kazakh' : 'russian']}'),
//           backgroundColor: Colors.green,
//         ),
//       );
      
//       // TODO: Навигация на экран игры
//       await Future.delayed(const Duration(milliseconds: 500));
      
//       // Позже добавим навигацию на конкретные экраны игр
//       // Navigator.push(context, MaterialPageRoute(builder: (context) => GameScreen(game: game)));
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }
// }






import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';

// Импорты созданных игр
import 'memory_game_screen.dart';
import 'quiz_game_screen.dart';
import 'matching_game_screen.dart';
import 'word_game_screen.dart';
import 'find_word_game_screen.dart';
import 'sound_game_screen.dart';
import 'puzzle_game_screen.dart';
import 'chain_game_screen.dart';
import 'typing_game_screen.dart';
import 'vocabulary_game_screen.dart';

import '../providers/game_provider.dart';
import '../providers/language_provider.dart';

class GameDetailScreen extends StatefulWidget {
  final String gameId;

  const GameDetailScreen({Key? key, required this.gameId}) : super(key: key);

  @override
  _GameDetailScreenState createState() => _GameDetailScreenState();
}

class _GameDetailScreenState extends State<GameDetailScreen> {
  late Map<String, dynamic> _game;
  bool _isLoading = false;
  bool _gameLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadGame();
  }

  void _loadGame() {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);
    final game = gameProvider.findGameById(widget.gameId);
    
    if (game != null) {
      setState(() {
        _game = game;
        _gameLoaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isKazakh = languageProvider.language == 'kazakh';

    if (!_gameLoaded) {
      return Scaffold(
        appBar: AppBar(
          title: Text(isKazakh ? 'Ойын' : 'Игра'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.purple),
              ),
              const SizedBox(height: 20),
              Text(
                isKazakh ? 'Ойын жүктелуде...' : 'Игра загружается...',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final gameType = _game['type'] ?? 'game';
    final difficulty = _game['difficulty'] ?? 'easy';
    final timeLimit = _game['timeLimit'];
    final maxScore = _game['maxScore'] ?? 100;
    final color = Color(_game['color']);
    final icon = IconData(_game['icon'], fontFamily: 'MaterialIcons');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isKazakh ? '🎮 Ойын туралы' : '🎮 Об игре',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: color.withOpacity(0.1),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              color.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header с иконкой
              Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.3),
                      color.withOpacity(0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Icon(icon, size: 50, color: color),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Text(
                        isKazakh 
                            ? _game['title']['kazakh']
                            : _game['title']['russian'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: color,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Описание
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info, color: color, size: 24),
                            const SizedBox(width: 10),
                            Text(
                              isKazakh ? 'Сипаттама' : 'Описание',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          isKazakh
                              ? _game['description']['kazakh']
                              : _game['description']['russian'],
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Статистика игры
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.analytics, color: color, size: 24),
                            const SizedBox(width: 10),
                            Text(
                              isKazakh ? 'Статистика' : 'Статистика',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        _buildStatRow(
                          icon: Icons.speed,
                          label: isKazakh ? 'Қиындық' : 'Сложность',
                          value: _getDifficultyText(difficulty, isKazakh),
                          color: _getDifficultyColor(difficulty),
                        ),
                        if (timeLimit != null)
                          _buildStatRow(
                            icon: Icons.timer,
                            label: isKazakh ? 'Уақыт шегі' : 'Лимит времени',
                            value: '$timeLimit ${isKazakh ? 'секунд' : 'сек'}',
                            color: Colors.blue,
                          ),
                        _buildStatRow(
                          icon: Icons.star,
                          label: isKazakh ? 'Макс. балл' : 'Макс. балл',
                          value: '$maxScore',
                          color: Colors.amber,
                        ),
                        _buildStatRow(
                          icon: Icons.games,
                          label: isKazakh ? 'Ойын түрі' : 'Тип игры',
                          value: _getGameTypeText(gameType, isKazakh),
                          color: color,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Инструкции
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.rule, color: color, size: 24),
                            const SizedBox(width: 10),
                            Text(
                              isKazakh ? 'Ережелер' : 'Правила',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ..._buildInstructions(gameType, isKazakh),
                      ],
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Кнопка начала игры
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color,
                          Color.lerp(color, Colors.white, 0.3)!,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.4),
                          blurRadius: 15,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: _isLoading ? null : _startGame,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_isLoading)
                              SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            else
                              Icon(Icons.play_arrow, size: 28, color: Colors.white),
                            const SizedBox(width: 15),
                            Text(
                              isKazakh ? 'ОЙЫНДЫ БАСТАУ' : 'НАЧАТЬ ИГРУ',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
      );
    }

  String _getGameTypeText(String type, bool isKazakh) {
    if (isKazakh) {
      switch (type) {
        case 'memory': return 'Есте сақтау';
        case 'quiz': return 'Тест';
        case 'matching': return 'Сәйкестендіру';
        case 'word': return 'Сөз құрастыру';
        case 'find_word': return 'Сөз табу';
        case 'sound': return 'Дыбыс тану';
        case 'puzzle': return 'Әріп құлып';
        case 'chain': return 'Сөздер тізбегі';
        case 'typing': return 'Тезу жылдамдығы';
        case 'vocabulary': return 'Сөздер қоры';
        case 'mirror': return 'Әріптер айнасы';
        case 'race': return 'Сөз жарысы';
        case 'maze': return 'Әліпби лабиринті';
        case '3d': return 'Көлемдік әріптер';
        default: return 'Ойын';
      }
    } else {
      switch (type) {
        case 'memory': return 'Память';
        case 'quiz': return 'Тест';
        case 'matching': return 'Сопоставление';
        case 'word': return 'Составление слов';
        case 'find_word': return 'Найди слово';
        case 'sound': return 'Распознавание звуков';
        case 'puzzle': return 'Буквенный замок';
        case 'chain': return 'Цепочка слов';
        case 'typing': return 'Скорость набора';
        case 'vocabulary': return 'Словарный запас';
        case 'mirror': return 'Зеркало букв';
        case 'race': return 'Гонка слов';
        case 'maze': return 'Алфавитный лабиринт';
        case '3d': return 'Объемные буквы';
        default: return 'Игра';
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

  List<Widget> _buildInstructions(String gameType, bool isKazakh) {
    List<String> instructions;
    
    if (isKazakh) {
      switch (gameType) {
        case 'memory':
          instructions = [
            '• Карталарды бір-бірден ашыңыз',
            '• Бірдей әріптерді табыңыз',
            '• Барлық жұптарды тапқанша қайталаңыз',
            '• Есте сақтау қабілетіңізді сынаңыз',
          ];
          break;
        case 'quiz':
          instructions = [
            '• Сұрақтарға мұқият оқып шығыңыз',
            '• Дұрыс жауапты таңдаңыз',
            '• Әр дұрыс жауап балл береді',
            '• Уақытты тиімді пайдаланыңыз',
          ];
          break;
        case 'matching':
          instructions = [
            '• Әріптер мен олардың сипаттамаларын сәйкестендіріңіз',
            '• Әріп пен оның анықтамасын табыңыз',
            '• Барлық жұптарды дұрыс байлаңыз',
            '• Тез шешім қабылдаңыз',
          ];
          break;
        case 'word':
          instructions = [
            '• Берілген әріптерден сөз құрастырыңыз',
            '• Мақсатты сөзді құрастырыңыз',
            '• Әр дұрыс сөз балл береді',
            '• Уақытты тиімді пайдаланыңыз',
          ];
          break;
        case 'find_word':
          instructions = [
            '• Сөздерді көлденең немесе тік табыңыз',
            '• Сөздерді сызып көрсетіңіз',
            '• Әр табылған сөз балл береді',
            '• Тез табуға тырысыңыз',
          ];
          break;
        case 'sound':
          instructions = [
            '• Дыбысты тыңдаңыз',
            '• Дыбысқа сәйкес әріпті табыңыз',
            '• Әр дұрыс жауап балл береді',
            '• Дыбыстарды мұқият тыңдаңыз',
          ];
          break;
        case 'puzzle':
          instructions = [
            '• Әріп бөлшектерін дұрыс тәртіпке келтіріңіз',
            '• Бөлшектерді тартып орнын ауыстырыңыз',
            '• Әріпті құрастырыңыз',
            '• Логикаңызды пайдаланыңыз',
          ];
          break;
        case 'chain':
          instructions = [
            '• Әрбір жаңа сөз алдыңғы сөздің соңғы әрпінен басталуы керек',
            '• Қазақша сөздерді қолданыңыз',
            '• Әр дұрыс сөз балл береді',
            '• Сөздер тізбегін ұзартыңыз',
          ];
          break;
        case 'typing':
          instructions = [
            '• Көрсетілген әріпті тезіңіз',
            '• Дәлдікке назар аударыңыз',
            '• Жылдамдық пен дәлдікті теңестіріңіз',
            '• Клавиатураны тез пайдаланыңыз',
          ];
          break;
        case 'vocabulary':
          instructions = [
            '• Сөздің мағынасын табыңыз',
            '• Дұрыс анықтаманы таңдаңыз',
            '• Әр дұрыс жауап балл береді',
            '• Сөздік қорыңызды кеңейтіңіз',
          ];
          break;
        default:
          instructions = [
            '• Ережелерді мұқият оқыңыз',
            '• Ойынды бастау үшін түймені басыңыз',
            '• Мүмкіндігінше көп балл жинаңыз',
            '• Қателіктерден үйреніңіз',
          ];
      }
    } else {
      switch (gameType) {
        case 'memory':
          instructions = [
            '• Открывайте карточки по одной',
            '• Найдите одинаковые буквы',
            '• Повторяйте, пока не найдете все пары',
            '• Проверьте свою память',
          ];
          break;
        case 'quiz':
          instructions = [
            '• Внимательно читайте вопросы',
            '• Выберите правильный ответ',
            '• Каждый правильный ответ дает баллы',
            '• Используйте время эффективно',
          ];
          break;
        case 'matching':
          instructions = [
            '• Сопоставьте буквы с их описаниями',
            '• Найдите букву и её определение',
            '• Правильно соедините все пары',
            '• Принимайте решения быстро',
          ];
          break;
        case 'word':
          instructions = [
            '• Составьте слово из данных букв',
            '• Соберите целевое слово',
            '• Каждое правильное слово дает баллы',
            '• Используйте время эффективно',
          ];
          break;
        case 'find_word':
          instructions = [
            '• Найдите слова по горизонтали или вертикали',
            '• Выделите слова линией',
            '• Каждое найденное слово дает баллы',
            '• Старайтесь находить слова быстро',
          ];
          break;
        case 'sound':
          instructions = [
            '• Прослушайте звук',
            '• Найдите букву, соответствующую звуку',
            '• Каждый правильный ответ дает баллы',
            '• Внимательно слушайте звуки',
          ];
          break;
        case 'puzzle':
          instructions = [
            '• Расставьте части буквы в правильном порядке',
            '• Перетаскивайте части, чтобы поменять местами',
            '• Соберите букву',
            '• Используйте логику',
          ];
          break;
        case 'chain':
          instructions = [
            '• Каждое новое слово должно начинаться с последней буквы предыдущего',
            '• Используйте казахские слова',
            '• Каждое правильное слово дает баллы',
            '• Увеличивайте цепочку слов',
          ];
          break;
        case 'typing':
          instructions = [
            '• Наберите указанную букву',
            '• Обращайте внимание на точность',
            '• Сочетайте скорость и точность',
            '• Быстро используйте клавиатуру',
          ];
          break;
        case 'vocabulary':
          instructions = [
            '• Найдите значение слова',
            '• Выберите правильное определение',
            '• Каждый правильный ответ дает баллы',
            '• Расширяйте словарный запас',
          ];
          break;
        default:
          instructions = [
            '• Внимательно прочитайте правила',
            '• Нажмите кнопку для начала игры',
            '• Наберите как можно больше баллов',
            '• Учитесь на ошибках',
          ];
      }
    }
    
    return instructions.map((instruction) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, size: 18, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              instruction,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    )).toList();
  }

  void _startGame() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(milliseconds: 300));

    final gameType = _game['type'] ?? 'game';
    
    // Навигация на соответствующий экран игры
    switch (gameType) {
      case 'memory':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MemoryGameScreen(game: _game),
          ),
        );
        break;
        
      case 'quiz':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuizGameScreen(game: _game),
          ),
        );
        break;
        
      case 'matching':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MatchingGameScreen(game: _game),
          ),
        );
        break;
        
      case 'word':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WordGameScreen(game: _game),
          ),
        );
        break;
        
      case 'find_word':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FindWordGameScreen(game: _game),
          ),
        );
        break;
        
      case 'sound':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SoundGameScreen(game: _game),
          ),
        );
        break;
        
      case 'puzzle':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PuzzleGameScreen(game: _game),
          ),
        );
        break;
        
      case 'chain':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChainGameScreen(game: _game),
          ),
        );
        break;
        
      case 'typing':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TypingGameScreen(game: _game),
          ),
        );
        break;
        
      case 'vocabulary':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VocabularyGameScreen(game: _game),
          ),
        );
        break;
        
      // Для остальных игр (mirror, race, maze, 3d) показываем заглушку
      case 'mirror':
      case 'race':
      case 'maze':
      case '3d':
      default:
        _showGameStub(gameType);
        break;
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showGameStub(String gameType) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    final isKazakh = languageProvider.language == 'kazakh';
    final color = Color(_game['color']);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.build, color: color),
            SizedBox(width: 10),
            Text(isKazakh ? 'Жақында!' : 'Скоро!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getGameIcon(gameType),
              size: 60,
              color: color,
            ),
            SizedBox(height: 20),
            Text(
              isKazakh 
                  ? '"${_game['title']['kazakh']}" ойыны әзірленуде.'
                  : 'Игра "${_game['title']['russian']}" в разработке.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              isKazakh
                  ? 'Бұл ойын жақында қолжетімді болады.'
                  : 'Эта игра скоро будет доступна.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(isKazakh ? 'Түсінікті' : 'Понятно'),
          ),
        ],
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
}
