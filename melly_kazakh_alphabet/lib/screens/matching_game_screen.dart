// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'dart:math';
// import '../providers/language_provider.dart';
// import '../game_components/game_base.dart';
// import 'dart:async'; // Для Timer

// class MatchingGameScreen extends StatefulWidget {
//   final Map<String, dynamic> game;
  
//   const MatchingGameScreen({Key? key, required this.game}) : super(key: key);
  
//   @override
//   _MatchingGameScreenState createState() => _MatchingGameScreenState();
// }

// class _MatchingGameScreenState extends State<MatchingGameScreen> {
//   List<Map<String, dynamic>> _items = [];
//   List<String> _leftItems = [];
//   List<String> _rightItems = [];
//   Map<String, String?> _matches = {};
//   String? _selectedLeft;
//   String? _selectedRight;
//   int _score = 0;
//   int _completedPairs = 0;
//   late Timer _timer;
//   int _timeLeft = 120;
//   bool _gameWon = false;
  
//   @override
//   void initState() {
//     super.initState();
//     _initializeGame();
//     _startTimer();
//   }
  
//   @override
//   void dispose() {
//     _timer.cancel();
//     super.dispose();
//   }
  
//   void _initializeGame() {
//     // Казахские буквы и их значения
//     _items = [
//       {'letter': 'Ә', 'meaning': 'Төменгі-алдыңғы жазық дауыссыз'},
//       {'letter': 'І', 'meaning': 'Жіңішке дауысты'},
//       {'letter': 'Ң', 'meaning': 'Көмей дауыссызы'},
//       {'letter': 'Ғ', 'meaning': 'Күрделі дауыссыз'},
//       {'letter': 'Ү', 'meaning': 'Төменгі-алдыңғы дөңгелектелген'},
//       {'letter': 'Ұ', 'meaning': 'Ұзын дөңгелектелген'},
//       {'letter': 'Қ', 'meaning': 'Күрделі дауыссыз'},
//       {'letter': 'Ө', 'meaning': 'Төменгі-алдыңғы дөңгелектелген'},
//     ];
    
//     _leftItems = _items.map((item) => item['letter'] as String).toList();
// _rightItems = _items.map((item) => item['meaning'] as String).toList();
    
//     // Перемешиваем правую колонку
//     _rightItems.shuffle(Random());
    
//     _matches = {};
//     _selectedLeft = null;
//     _selectedRight = null;
//     _score = 0;
//     _completedPairs = 0;
//     _gameWon = false;
//     _timeLeft = 120;
//   }
  
//   void _startTimer() {
//     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       if (_timeLeft > 0 && !_gameWon) {
//         setState(() {
//           _timeLeft--;
//         });
//       } else if (_timeLeft == 0 && !_gameWon) {
//         _gameOver(false);
//       }
//     });
//   }
  
//   void _selectLeft(String item) {
//     if (_matches.containsKey(item) || _gameWon) return;
    
//     setState(() {
//       _selectedLeft = _selectedLeft == item ? null : item;
//       _selectedRight = null;
//     });
    
//     _checkMatch();
//   }
  
//   void _selectRight(String item) {
//     if (_matches.containsValue(item) || _gameWon) return;
    
//     setState(() {
//       _selectedRight = _selectedRight == item ? null : item;
//     });
    
//     _checkMatch();
//   }
  
//   void _checkMatch() {
//     if (_selectedLeft != null && _selectedRight != null) {
//       final correctMeaning = _items
//           .firstWhere((element) => element['letter'] == _selectedLeft)['meaning'];
      
//       if (_selectedRight == correctMeaning) {
//         // Правильное совпадение
//         setState(() {
//           _matches[_selectedLeft!] = _selectedRight;
//           _score += 50;
//           _completedPairs++;
//           _selectedLeft = null;
//           _selectedRight = null;
//         });
        
//         if (_completedPairs == _items.length) {
//           _gameWon = true;
//           _timer.cancel();
//           _score += 100; // Бонус за победу
//         }
//       } else {
//         // Неправильное совпадение
//         Future.delayed(Duration(milliseconds: 500), () {
//           setState(() {
//             _selectedLeft = null;
//             _selectedRight = null;
//             _score = (_score - 10).clamp(0, 1000); // Штраф
//           });
//         });
//       }
//     }
//   }
  
//   void _gameOver(bool isWin) {
//     _timer.cancel();
//     setState(() {
//       _gameWon = !isWin ? false : true;
//     });
//   }
  
//   void _restartGame() {
//     _timer.cancel();
//     _initializeGame();
//     _startTimer();
//   }
  
//   Widget _buildLeftItem(String item) {
//     final isSelected = _selectedLeft == item;
//     final isMatched = _matches.containsKey(item);
//     final color = Color(widget.game['color']);
    
//     return Material(
//       elevation: isSelected ? 8 : 2,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         width: 120,
//         height: 80,
//         decoration: BoxDecoration(
//           color: isMatched
//               ? Colors.green.withOpacity(0.2)
//               : isSelected
//                   ? color.withOpacity(0.3)
//                   : Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: isMatched
//                 ? Colors.green
//                 : isSelected
//                     ? color
//                     : Colors.grey[300]!,
//             width: isMatched || isSelected ? 2 : 1,
//           ),
//         ),
//         child: Center(
//           child: Text(
//             item,
//             style: TextStyle(
//               fontSize: 36,
//               fontWeight: FontWeight.bold,
//               color: isMatched ? Colors.green : color,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
  
//   Widget _buildRightItem(String item) {
//     final isSelected = _selectedRight == item;
//     final isMatched = _matches.containsValue(item);
//     final color = Color(widget.game['color']);
    
//     return Material(
//       elevation: isSelected ? 8 : 2,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         width: 200,
//         height: 80,
//         decoration: BoxDecoration(
//           color: isMatched
//               ? Colors.green.withOpacity(0.2)
//               : isSelected
//                   ? color.withOpacity(0.3)
//                   : Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: isMatched
//                 ? Colors.green
//                 : isSelected
//                     ? color
//                     : Colors.grey[300]!,
//             width: isMatched || isSelected ? 2 : 1,
//           ),
//         ),
//         child: Center(
//           child: Padding(
//             padding: EdgeInsets.all(8),
//             child: Text(
//               item,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: isMatched ? Colors.green : Colors.black87,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
  
//   Widget _buildConnection(String leftItem, String rightItem) {
//     return CustomPaint(
//       size: Size(100, 50),
//       painter: _ConnectionPainter(
//         color: Colors.green,
//         isConnected: _matches[leftItem] == rightItem,
//       ),
//     );
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final languageProvider = Provider.of<LanguageProvider>(context);
//     final isKazakh = languageProvider.language == 'kazakh';
//     final color = Color(widget.game['color']);
    
//     return BaseGameScreen(
//       game: widget.game,
//       child: Column(
//         children: [
//           // Статистика
//           Container(
//             padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//             color: color.withOpacity(0.05),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildStatItem(
//                   icon: Icons.timer,
//                   label: 'Қалған уақыт',
//                   value: '${_timeLeft ~/ 60}:${(_timeLeft % 60).toString().padLeft(2, '0')}',
//                   color: _timeLeft > 60 ? Colors.green : Colors.red,
//                 ),
//                 _buildStatItem(
//                   icon: Icons.score,
//                   label: 'Балл',
//                   value: '$_score',
//                   color: Colors.green,
//                 ),
//                 _buildStatItem(
//                   icon: Icons.check_circle,
//                   label: 'Жұптар',
//                   value: '$_completedPairs/${_items.length}',
//                   color: Colors.blue,
//                 ),
//               ],
//             ),
//           ),
          
//           Expanded(
//             child: Padding(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   // Инструкция
//                   Container(
//                     padding: EdgeInsets.all(15),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Row(
//                       children: [
//                         Icon(Icons.info, color: Colors.blue),
//                         SizedBox(width: 10),
//                         Expanded(
//                           child: Text(
//                             isKazakh
//                                 ? 'Әріптер мен олардың сипаттамаларын сәйкестендіріңіз'
//                                 : 'Сопоставьте буквы с их описаниями',
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: Colors.blue[800],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
                  
//                   SizedBox(height: 20),
                  
//                   // Игровое поле
//                   Expanded(
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         // Левая колонка (буквы)
//                         Expanded(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: _leftItems.map((item) {
//                               return GestureDetector(
//                                 onTap: () => _selectLeft(item),
//                                 child: _buildLeftItem(item),
//                               );
//                             }).toList(),
//                           ),
//                         ),
                        
//                         // Середина (соединения)
//                         Container(
//                           width: 100,
//                           child: Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: _leftItems.map((leftItem) {
//                                 final rightItem = _matches[leftItem];
//                                 if (rightItem != null) {
//                                   return _buildConnection(leftItem, rightItem);
//                                 }
//                                 return SizedBox(height: 80);
//                               }).toList(),
//                             ),
//                           ),
//                         ),
                        
//                         // Правая колонка (описания)
//                         Expanded(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: _rightItems.map((item) {
//                               return GestureDetector(
//                                 onTap: () => _selectRight(item),
//                                 child: _buildRightItem(item),
//                               );
//                             }).toList(),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
          
//           if (_gameWon)
//             Container(
//               padding: EdgeInsets.all(20),
//               color: Colors.green.withOpacity(0.1),
//               child: Column(
//                 children: [
//                   Icon(Icons.celebration, size: 50, color: Colors.green),
//                   SizedBox(height: 10),
//                   Text(
//                     isKazakh ? 'Тамаша! Барлық жұптар табылды!' : 'Отлично! Все пары найдены!',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   GameButton(
//                     onPressed: _restartGame,
//                     text: isKazakh ? 'Қайта ойнау' : 'Играть снова',
//                     color: color,
//                     icon: Icons.replay,
//                   ),
//                 ],
//               ),
//             ),
          
//           Padding(
//             padding: EdgeInsets.all(20),
//             child: Text(
//               isKazakh
//                   ? 'Бір әріпті, содан кейін оған сәйкес сипаттаманы таңдаңыз'
//                   : 'Выберите букву, затем соответствующее описание',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey[600],
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildStatItem({
//     required IconData icon,
//     required String label,
//     required String value,
//     required Color color,
//   }) {
//     return Column(
//       children: [
//         Icon(icon, color: color, size: 24),
//         SizedBox(height: 5),
//         Text(
//           label,
//           style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//         ),
//         SizedBox(height: 2),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _ConnectionPainter extends CustomPainter {
//   final Color color;
//   final bool isConnected;
  
//   _ConnectionPainter({required this.color, required this.isConnected});
  
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = isConnected ? Colors.green : Colors.grey[300]!
//       ..strokeWidth = 3
//       ..strokeCap = StrokeCap.round;
    
//     final path = Path()
//       ..moveTo(0, size.height / 2)
//       ..cubicTo(
//         size.width / 4, size.height / 2,
//         size.width * 3 / 4, size.height / 2,
//         size.width, size.height / 2,
//       );
    
//     canvas.drawPath(path, paint);
    
//     if (isConnected) {
//       final circlePaint = Paint()
//         ..color = Colors.green
//         ..style = PaintingStyle.fill;
      
//       canvas.drawCircle(Offset(size.width / 2, size.height / 2), 6, circlePaint);
//     }
//   }
  
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class MatchingGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const MatchingGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _MatchingGameScreenState createState() => _MatchingGameScreenState();
}

class _MatchingGameScreenState extends State<MatchingGameScreen> {
  List<Map<String, dynamic>> _items = [];
  List<String> _leftItems = [];
  List<String> _rightItems = [];
  Map<String, String?> _matches = {};
  String? _selectedLeft;
  String? _selectedRight;
  int _score = 0;
  int _completedPairs = 0;
  late Timer _timer;
  int _timeLeft = 120;
  bool _gameWon = false;
  
  @override
  void initState() {
    super.initState();
    _initializeGame();
    _startTimer();
  }
  
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  
  void _initializeGame() {
    // Казахские буквы и их значения
    _items = [
      {'letter': 'Ә', 'meaning': 'Төменгі-алдыңғы жазық дауыссыз'},
      {'letter': 'І', 'meaning': 'Жіңішке дауысты'},
      {'letter': 'Ң', 'meaning': 'Көмей дауыссызы'},
      {'letter': 'Ғ', 'meaning': 'Күрделі дауыссыз'},
      {'letter': 'Ү', 'meaning': 'Төменгі-алдыңғы дөңгелектелген'},
      {'letter': 'Ұ', 'meaning': 'Ұзын дөңгелектелген'},
      {'letter': 'Қ', 'meaning': 'Күрделі дауыссыз'},
      {'letter': 'Ө', 'meaning': 'Төменгі-алдыңғы дөңгелектелген'},
    ];
    
    _leftItems = _items.map((item) => item['letter'] as String).toList();
    _rightItems = _items.map((item) => item['meaning'] as String).toList();
    
    // Перемешиваем правую колонку
    _rightItems.shuffle(Random());
    
    _matches = {};
    _selectedLeft = null;
    _selectedRight = null;
    _score = 0;
    _completedPairs = 0;
    _gameWon = false;
    _timeLeft = 120;
  }
  
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_gameWon) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && !_gameWon) {
        _gameOver(false);
      }
    });
  }
  
  void _selectLeft(String item) {
    if (_matches.containsKey(item) || _gameWon) return;
    
    setState(() {
      _selectedLeft = _selectedLeft == item ? null : item;
      _selectedRight = null;
    });
    
    _checkMatch();
  }
  
  void _selectRight(String item) {
    if (_matches.containsValue(item) || _gameWon) return;
    
    setState(() {
      _selectedRight = _selectedRight == item ? null : item;
    });
    
    _checkMatch();
  }
  
  void _checkMatch() {
    if (_selectedLeft != null && _selectedRight != null) {
      final correctMeaning = _items
          .firstWhere((element) => element['letter'] == _selectedLeft)['meaning'];
      
      if (_selectedRight == correctMeaning) {
        // Правильное совпадение
        setState(() {
          _matches[_selectedLeft!] = _selectedRight;
          _score += 50;
          _completedPairs++;
          _selectedLeft = null;
          _selectedRight = null;
        });
        
        if (_completedPairs == _items.length) {
          _gameWon = true;
          _timer.cancel();
          _score += 100; // Бонус за победу
        }
      } else {
        // Неправильное совпадение
        Future.delayed(Duration(milliseconds: 500), () {
          setState(() {
            _selectedLeft = null;
            _selectedRight = null;
            _score = (_score - 10).clamp(0, 1000); // Штраф
          });
        });
      }
    }
  }
  
  void _gameOver(bool isWin) {
    _timer.cancel();
    setState(() {
      _gameWon = !isWin ? false : true;
    });
  }
  
  void _restartGame() {
    _timer.cancel();
    _initializeGame();
    _startTimer();
  }
  
  Widget _buildLeftItem(String item) {
    final isSelected = _selectedLeft == item;
    final isMatched = _matches.containsKey(item);
    final color = Color(widget.game['color']);
    
    return Material(
      elevation: isSelected ? 8 : 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        height: 70,
        decoration: BoxDecoration(
          color: isMatched
              ? Colors.green.withOpacity(0.2)
              : isSelected
                  ? color.withOpacity(0.3)
                  : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isMatched
                ? Colors.green
                : isSelected
                    ? color
                    : Colors.grey[300]!,
            width: isMatched || isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            item,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isMatched ? Colors.green : color,
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildRightItem(String item) {
    final isSelected = _selectedRight == item;
    final isMatched = _matches.containsValue(item);
    final color = Color(widget.game['color']);
    
    return Material(
      elevation: isSelected ? 8 : 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 160,
        height: 70,
        decoration: BoxDecoration(
          color: isMatched
              ? Colors.green.withOpacity(0.2)
              : isSelected
                  ? color.withOpacity(0.3)
                  : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isMatched
                ? Colors.green
                : isSelected
                    ? color
                    : Colors.grey[300]!,
            width: isMatched || isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              item,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isMatched ? Colors.green : Colors.black87,
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildConnection(String leftItem, String rightItem) {
    return CustomPaint(
      size: Size(80, 40),
      painter: _ConnectionPainter(
        color: Colors.green,
        isConnected: _matches[leftItem] == rightItem,
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isKazakh = languageProvider.language == 'kazakh';
    final color = Color(widget.game['color']);
    
    return BaseGameScreen(
      game: widget.game,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Статистика
            Container(
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              color: color.withOpacity(0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(
                    icon: Icons.timer,
                    label: 'Қалған уақыт',
                    value: '${_timeLeft ~/ 60}:${(_timeLeft % 60).toString().padLeft(2, '0')}',
                    color: _timeLeft > 60 ? Colors.green : Colors.red,
                  ),
                  _buildStatItem(
                    icon: Icons.score,
                    label: 'Балл',
                    value: '$_score',
                    color: Colors.green,
                  ),
                  _buildStatItem(
                    icon: Icons.check_circle,
                    label: 'Жұптар',
                    value: '$_completedPairs/${_items.length}',
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 10),
            
            // Инструкция
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.blue, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isKazakh
                          ? 'Әріптер мен олардың сипаттамаларын сәйкестендіріңіз'
                          : 'Сопоставьте буквы с их описаниями',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue[800],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Игровое поле
            Container(
              height: MediaQuery.of(context).size.height * 0.5, // 50% экрана
              margin: EdgeInsets.all(10),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Левая колонка (буквы)
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: _leftItems.asMap().entries.map((entry) {
                                final index = entry.key;
                                final item = entry.value;
                                return Container(
                                  margin: EdgeInsets.symmetric(vertical: 8),
                                  child: GestureDetector(
                                    onTap: () => _selectLeft(item),
                                    child: _buildLeftItem(item),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          
                          // Середина (соединения)
                          Container(
                            width: 80,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: _leftItems.map((leftItem) {
                                final rightItem = _matches[leftItem];
                                if (rightItem != null) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(vertical: 8),
                                    child: _buildConnection(leftItem, rightItem),
                                  );
                                }
                                return Container(
                                  margin: EdgeInsets.symmetric(vertical: 8),
                                  height: 70,
                                  width: 80,
                                );
                              }).toList(),
                            ),
                          ),
                          
                          // Правая колонка (описания)
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: _rightItems.asMap().entries.map((entry) {
                                final index = entry.key;
                                final item = entry.value;
                                return Container(
                                  margin: EdgeInsets.symmetric(vertical: 8),
                                  child: GestureDetector(
                                    onTap: () => _selectRight(item),
                                    child: _buildRightItem(item),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Подсказка
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                isKazakh
                    ? 'Бір әріпті, содан кейін оған сәйкес сипаттаманы таңдаңыз'
                    : 'Выберите букву, затем соответствующее описание',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            
            // Кнопка перезапуска
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: GameButton(
                      onPressed: _restartGame,
                      text: isKazakh ? 'Қайта бастау' : 'Начать заново',
                      color: color,
                      icon: Icons.replay,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GameButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      text: isKazakh ? 'Шығу' : 'Выйти',
                      color: Colors.grey,
                      icon: Icons.exit_to_app,
                    ),
                  ),
                ],
              ),
            ),
            
            // Победа сообщение
            if (_gameWon)
              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Icon(Icons.celebration, size: 40, color: Colors.green),
                    SizedBox(height: 10),
                    Text(
                      isKazakh ? 'Тамаша! Барлық жұптар табылды!' : 'Отлично! Все пары найдены!',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      isKazakh 
                          ? 'Сіз $_score балл жинадыңыз!'  // ТУЗЕТУ: _score қолданып
                          : 'Вы набрали $_score баллов!',  // ТУЗЕТУ: _score қолданып
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.green[700],
                      ),
                    ),
                  ],
                ),
              ),
            
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _ConnectionPainter extends CustomPainter {
  final Color color;
  final bool isConnected;
  
  _ConnectionPainter({required this.color, required this.isConnected});
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isConnected ? Colors.green : Colors.grey[300]!
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    
    final path = Path()
      ..moveTo(0, size.height / 2)
      ..cubicTo(
        size.width / 4, size.height / 2,
        size.width * 3 / 4, size.height / 2,
        size.width, size.height / 2,
      );
    
    canvas.drawPath(path, paint);
    
    if (isConnected) {
      final circlePaint = Paint()
        ..color = Colors.green
        ..style = PaintingStyle.fill;
      
      canvas.drawCircle(Offset(size.width / 2, size.height / 2), 5, circlePaint);
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class GameButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color color;
  final IconData icon;
  
  const GameButton({
    Key? key,
    required this.onPressed,
    required this.text,
    required this.color,
    required this.icon,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(
        text,
        style: TextStyle(fontSize: 14),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
      ),
    );
  }
}