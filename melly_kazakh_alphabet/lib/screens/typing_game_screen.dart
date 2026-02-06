// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'dart:math';
// import '../providers/language_provider.dart';
// import '../game_components/game_base.dart';
// import 'dart:async'; // Для Timer

// class TypingGameScreen extends StatefulWidget {
//   final Map<String, dynamic> game;
  
//   const TypingGameScreen({Key? key, required this.game}) : super(key: key);
  
//   @override
//   _TypingGameScreenState createState() => _TypingGameScreenState();
// }

// class _TypingGameScreenState extends State<TypingGameScreen> {
//   List<String> _targetLetters = [];
//   String _currentLetter = '';
//   String _userInput = '';
//   int _score = 0;
//   int _correctCount = 0;
//   int _totalCount = 0;
//   late Timer _timer;
//   int _timeLeft = 60;
//   bool _gameActive = true;
//   int _streak = 0;
//   int _maxStreak = 0;
//   double _accuracy = 100.0;
//   List<Map<String, dynamic>> _typingHistory = [];
//   final Random _random = Random();
  
//   final List<String> _kazakhLetters = [
//     'Ә', 'І', 'Ң', 'Ғ', 'Ү', 'Ұ', 'Қ', 'Ө', 'Һ',
//     'А', 'Б', 'В', 'Г', 'Д', 'Е', 'Ё', 'Ж', 'З',
//     'И', 'Й', 'К', 'Л', 'М', 'Н', 'О', 'П', 'Р',
//     'С', 'Т', 'У', 'Ф', 'Х', 'Ц', 'Ч', 'Ш', 'Щ',
//     'Ъ', 'Ы', 'Ь', 'Э', 'Ю', 'Я'
//   ];
  
//   @override
//   void initState() {
//     super.initState();
//     _initializeGame();
//     _startTimer();
//     _nextLetter();
//   }
  
//   @override
//   void dispose() {
//     _timer.cancel();
//     super.dispose();
//   }
  
//   void _initializeGame() {
//     _targetLetters = [];
//     for (int i = 0; i < 50; i++) {
//       _targetLetters.add(_kazakhLetters[_random.nextInt(_kazakhLetters.length)]);
//     }
    
//     _score = 0;
//     _correctCount = 0;
//     _totalCount = 0;
//     _timeLeft = 60;
//     _gameActive = true;
//     _streak = 0;
//     _maxStreak = 0;
//     _accuracy = 100.0;
//     _typingHistory = [];
//   }
  
//   void _startTimer() {
//     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       if (_timeLeft > 0 && _gameActive) {
//         setState(() {
//           _timeLeft--;
//         });
//       } else if (_timeLeft == 0 && _gameActive) {
//         _endGame();
//       }
//     });
//   }
  
//   void _nextLetter() {
//     if (_targetLetters.isEmpty || !_gameActive) {
//       _endGame();
//       return;
//     }
    
//     setState(() {
//       _currentLetter = _targetLetters.removeAt(0);
//       _userInput = '';
//     });
//   }
  
//   void _handleKeyPress(String key) {
//     if (!_gameActive) return;
    
//     setState(() {
//       _userInput = key;
//       _totalCount++;
      
//       final isCorrect = key == _currentLetter;
//       final now = DateTime.now();
      
//       _typingHistory.add({
//         'letter': _currentLetter,
//         'input': key,
//         'correct': isCorrect,
//         'time': now,
//       });
      
//       if (isCorrect) {
//         _correctCount++;
//         _streak++;
//         if (_streak > _maxStreak) _maxStreak = _streak;
        
//         // Начисляем баллы
//         int letterScore = 10;
//         if (_streak >= 5) letterScore += 5; // Бонус за серию
//         if (_streak >= 10) letterScore += 10;
        
//         _score += letterScore;
        
//         // Добавляем время за правильный ввод
//         _timeLeft += 1;
        
//         _nextLetter();
//       } else {
//         _streak = 0;
//         _timeLeft = (_timeLeft - 2).clamp(0, 180); // Штраф за ошибку
//       }
      
//       _accuracy = (_correctCount / _totalCount * 100);
//     });
//   }
  
//   void _endGame() {
//     _timer.cancel();
//     setState(() {
//       _gameActive = false;
//     });
//   }
  
//   void _restartGame() {
//     _timer.cancel();
//     _initializeGame();
//     _startTimer();
//     _nextLetter();
//   }
  
//   Widget _buildKeyboard() {
//     final color = Color(widget.game['color']);
    
//     // Разбиваем клавиатуру на строки
//     final List<List<String>> keyboardRows = [
//       ['Ә', 'І', 'Ң', 'Ғ', 'Ү', 'Ұ', 'Қ', 'Ө', 'Һ'],
//       ['А', 'Б', 'В', 'Г', 'Д', 'Е', 'Ё', 'Ж', 'З'],
//       ['И', 'Й', 'К', 'Л', 'М', 'Н', 'О', 'П', 'Р'],
//       ['С', 'Т', 'У', 'Ф', 'Х', 'Ц', 'Ч', 'Ш', 'Щ'],
//       ['Ъ', 'Ы', 'І', 'Ь', 'Э', 'Ю', 'Я', '⌫'],
//     ];
    
//     return Column(
//       children: keyboardRows.map((row) {
//         return Padding(
//           padding: EdgeInsets.symmetric(vertical: 5),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: row.map((key) {
//               if (key == '⌫') {
//                 return _buildBackspaceKey(color);
//               }
//               return _buildKey(key, color);
//             }).toList(),
//           ),
//         );
//       }).toList(),
//     );
//   }
  
//   Widget _buildKey(String letter, Color color) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 3),
//       child: Material(
//         elevation: 3,
//         borderRadius: BorderRadius.circular(8),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(8),
//           onTap: () => _handleKeyPress(letter),
//           child: Container(
//             width: 40,
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(color: color.withOpacity(0.5)),
//             ),
//             child: Center(
//               child: Text(
//                 letter,
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: color,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
  
//   Widget _buildBackspaceKey(Color color) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 3),
//       child: Material(
//         elevation: 3,
//         borderRadius: BorderRadius.circular(8),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(8),
//           onTap: () {
//             if (_userInput.isNotEmpty) {
//               setState(() {
//                 _userInput = '';
//               });
//             }
//           },
//           child: Container(
//             width: 60,
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.red.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(color: Colors.red),
//             ),
//             child: Center(
//               child: Icon(Icons.backspace, color: Colors.red, size: 24),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
  
//   Widget _buildCurrentLetter() {
//     final color = Color(widget.game['color']);
    
//     return Container(
//       padding: EdgeInsets.all(30),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: color.withOpacity(0.3)),
//       ),
//       child: Column(
//         children: [
//           Text(
//             'Енгізу керек:',
//             style: TextStyle(
//               fontSize: 18,
//               color: Colors.grey[600],
//             ),
//           ),
//           SizedBox(height: 15),
//           Text(
//             _currentLetter,
//             style: TextStyle(
//               fontSize: 72,
//               fontWeight: FontWeight.bold,
//               color: color,
//             ),
//           ),
//           SizedBox(height: 15),
//           Container(
//             padding: EdgeInsets.all(15),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.grey[300]!),
//             ),
//             child: Text(
//               _userInput.isEmpty ? '?' : _userInput,
//               style: TextStyle(
//                 fontSize: 36,
//                 fontWeight: FontWeight.bold,
//                 color: _userInput == _currentLetter ? Colors.green : Colors.red,
//               ),
//             ),
//           ),
//         ],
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
//                   label: 'Уақыт',
//                   value: '$_timeLeft',
//                   color: _timeLeft > 30 ? Colors.green : Colors.red,
//                 ),
//                 _buildStatItem(
//                   icon: Icons.score,
//                   label: 'Балл',
//                   value: '$_score',
//                   color: Colors.green,
//                 ),
//                 _buildStatItem(
//                   icon: Icons.bolt,
//                   label: 'Стрик',
//                   value: '$_streak',
//                   color: _streak >= 5 ? Colors.orange : Colors.blue,
//                 ),
//               ],
//             ),
//           ),
          
//           Expanded(
//             child: Padding(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   // Дополнительная статистика
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _buildMiniStat(
//                         label: 'Дұрыс',
//                         value: '$_correctCount',
//                         color: Colors.green,
//                       ),
//                       _buildMiniStat(
//                         label: 'Дәлдік',
//                         value: '${_accuracy.toStringAsFixed(1)}%',
//                         color: _accuracy >= 90 ? Colors.green : Colors.orange,
//                       ),
//                       _buildMiniStat(
//                         label: 'Макс стрик',
//                         value: '$_maxStreak',
//                         color: Colors.purple,
//                       ),
//                     ],
//                   ),
                  
//                   SizedBox(height: 20),
                  
//                   _buildCurrentLetter(),
                  
//                   SizedBox(height: 30),
                  
//                   // Клавиатура
//                   Expanded(
//                     child: SingleChildScrollView(
//                       child: _buildKeyboard(),
//                     ),
//                   ),
                  
//                   SizedBox(height: 20),
                  
//                   // Инструкция
//                   Container(
//                     padding: EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.info, color: Colors.blue, size: 18),
//                         SizedBox(width: 8),
//                         Text(
//                           isKazakh
//                               ? 'Көрсетілген әріпті басыңыз. Әр дұрыс жауап уақыт қосады!'
//                               : 'Нажмите указанную букву. Каждый правильный ответ добавляет время!',
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.blue[800],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
          
//           if (!_gameActive)
//             Container(
//               padding: EdgeInsets.all(20),
//               color: _score > 300 ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
//               child: Column(
//                 children: [
//                   Icon(
//                     _score > 300 ? Icons.celebration : Icons.speed,
//                     size: 60,
//                     color: _score > 300 ? Colors.green : Colors.orange,
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     isKazakh ? 'Ойын аяқталды!' : 'Игра окончена!',
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: _score > 300 ? Colors.green : Colors.orange,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Wrap(
//                     spacing: 20,
//                     runSpacing: 10,
//                     alignment: WrapAlignment.center,
//                     children: [
//                       _buildResultStat('Қорытқы балл', '$_score', Colors.green),
//                       _buildResultStat('Дәлдік', '${_accuracy.toStringAsFixed(1)}%', 
//                           _accuracy >= 90 ? Colors.green : Colors.orange),
//                       _buildResultStat('Макс стрик', '$_maxStreak', Colors.purple),
//                       _buildResultStat('Дұрыс жауап', '$_correctCount', Colors.blue),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   GameButton(
//                     onPressed: _restartGame,
//                     text: isKazakh ? 'Қайта бастау' : 'Начать заново',
//                     color: color,
//                     icon: Icons.replay,
//                   ),
//                 ],
//               ),
//             ),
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
  
//   Widget _buildMiniStat({
//     required String label,
//     required String value,
//     required Color color,
//   }) {
//     return Column(
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 12,
//             color: Colors.grey[600],
//           ),
//         ),
//         SizedBox(height: 2),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//       ],
//     );
//   }
  
//   Widget _buildResultStat(String label, String value, Color color) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: color.withOpacity(0.3)),
//       ),
//       child: Column(
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey[600],
//             ),
//           ),
//           SizedBox(height: 2),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class TypingGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const TypingGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _TypingGameScreenState createState() => _TypingGameScreenState();
}

class _TypingGameScreenState extends State<TypingGameScreen> {
  List<String> _targetLetters = [];
  String _currentLetter = '';
  String _userInput = '';
  int _score = 0;
  int _correctCount = 0;
  int _totalCount = 0;
  late Timer _timer;
  int _timeLeft = 60;
  bool _gameActive = true;
  int _streak = 0;
  int _maxStreak = 0;
  double _accuracy = 100.0;
  List<Map<String, dynamic>> _typingHistory = [];
  final Random _random = Random();
  
  final List<String> _kazakhLetters = [
    'Ә', 'І', 'Ң', 'Ғ', 'Ү', 'Ұ', 'Қ', 'Ө', 'Һ',
    'А', 'Б', 'В', 'Г', 'Д', 'Е', 'Ё', 'Ж', 'З',
    'И', 'Й', 'К', 'Л', 'М', 'Н', 'О', 'П', 'Р',
    'С', 'Т', 'У', 'Ф', 'Х', 'Ц', 'Ч', 'Ш', 'Щ',
    'Ъ', 'Ы', 'Ь', 'Э', 'Ю', 'Я'
  ];
  
  @override
  void initState() {
    super.initState();
    _initializeGame();
    _startTimer();
    _nextLetter();
  }
  
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  
  void _initializeGame() {
    _targetLetters = [];
    for (int i = 0; i < 50; i++) {
      _targetLetters.add(_kazakhLetters[_random.nextInt(_kazakhLetters.length)]);
    }
    
    _score = 0;
    _correctCount = 0;
    _totalCount = 0;
    _timeLeft = 60;
    _gameActive = true;
    _streak = 0;
    _maxStreak = 0;
    _accuracy = 100.0;
    _typingHistory = [];
  }
  
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && _gameActive) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && _gameActive) {
        _endGame();
      }
    });
  }
  
  void _nextLetter() {
    if (_targetLetters.isEmpty || !_gameActive) {
      _endGame();
      return;
    }
    
    setState(() {
      _currentLetter = _targetLetters.removeAt(0);
      _userInput = '';
    });
  }
  
  void _handleKeyPress(String key) {
    if (!_gameActive) return;
    
    setState(() {
      _userInput = key;
      _totalCount++;
      
      final isCorrect = key == _currentLetter;
      final now = DateTime.now();
      
      _typingHistory.add({
        'letter': _currentLetter,
        'input': key,
        'correct': isCorrect,
        'time': now,
      });
      
      if (isCorrect) {
        _correctCount++;
        _streak++;
        if (_streak > _maxStreak) _maxStreak = _streak;
        
        // Начисляем баллы
        int letterScore = 10;
        if (_streak >= 5) letterScore += 5; // Бонус за серию
        if (_streak >= 10) letterScore += 10;
        
        _score += letterScore;
        
        // Добавляем время за правильный ввод
        _timeLeft += 1;
        
        _nextLetter();
      } else {
        _streak = 0;
        _timeLeft = (_timeLeft - 2).clamp(0, 180); // Штраф за ошибку
      }
      
      _accuracy = (_correctCount / _totalCount * 100);
    });
  }
  
  void _endGame() {
    _timer.cancel();
    setState(() {
      _gameActive = false;
    });
  }
  
  void _restartGame() {
    _timer.cancel();
    _initializeGame();
    _startTimer();
    _nextLetter();
  }
  
  Widget _buildKeyboard() {
    final color = Color(widget.game['color']);
    
    // Разбиваем клавиатуру на строки
    final List<List<String>> keyboardRows = [
      ['Ә', 'І', 'Ң', 'Ғ', 'Ү', 'Ұ', 'Қ', 'Ө', 'Һ'],
      ['А', 'Б', 'В', 'Г', 'Д', 'Е', 'Ё', 'Ж', 'З'],
      ['И', 'Й', 'К', 'Л', 'М', 'Н', 'О', 'П', 'Р'],
      ['С', 'Т', 'У', 'Ф', 'Х', 'Ц', 'Ч', 'Ш', 'Щ'],
      ['Ъ', 'Ы', 'І', 'Ь', 'Э', 'Ю', 'Я', '⌫'],
    ];
    
    return SingleChildScrollView(
      child: Column(
        children: keyboardRows.map((row) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: row.map((key) {
                if (key == '⌫') {
                  return _buildBackspaceKey(color);
                }
                return _buildKey(key, color);
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
  
  Widget _buildKey(String letter, Color color) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: () => _handleKeyPress(letter),
          child: Container(
            width: 36,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: color.withOpacity(0.5)),
            ),
            child: Center(
              child: Text(
                letter,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildBackspaceKey(Color color) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: () {
            if (_userInput.isNotEmpty) {
              setState(() {
                _userInput = '';
              });
            }
          },
          child: Container(
            width: 50,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.red),
            ),
            child: Center(
              child: Icon(Icons.backspace, color: Colors.red, size: 20),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildCurrentLetter() {
    final color = Color(widget.game['color']);
    
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            'Енгізу керек:',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 10),
          Text(
            _currentLetter,
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Text(
              _userInput.isEmpty ? '?' : _userInput,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: _userInput == _currentLetter ? Colors.green : Colors.red,
              ),
            ),
          ),
        ],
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
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              color: color.withOpacity(0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(
                    icon: Icons.timer,
                    label: 'Уақыт',
                    value: '$_timeLeft',
                    color: _timeLeft > 30 ? Colors.green : Colors.red,
                  ),
                  _buildStatItem(
                    icon: Icons.score,
                    label: 'Балл',
                    value: '$_score',
                    color: Colors.green,
                  ),
                  _buildStatItem(
                    icon: Icons.bolt,
                    label: 'Стрик',
                    value: '$_streak',
                    color: _streak >= 5 ? Colors.orange : Colors.blue,
                  ),
                ],
              ),
            ),
            
            // Основное содержимое
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  // Дополнительная статистика
                  Container(
                    margin: EdgeInsets.only(bottom: 10),
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildMiniStat(
                          label: 'Дұрыс',
                          value: '$_correctCount',
                          color: Colors.green,
                        ),
                        _buildMiniStat(
                          label: 'Дәлдік',
                          value: '${_accuracy.toStringAsFixed(1)}%',
                          color: _accuracy >= 90 ? Colors.green : Colors.orange,
                        ),
                        _buildMiniStat(
                          label: 'Макс стрик',
                          value: '$_maxStreak',
                          color: Colors.purple,
                        ),
                      ],
                    ),
                  ),
                  
                  // Текущая буква
                  _buildCurrentLetter(),
                  
                  SizedBox(height: 10),
                  
                  // Инструкция
                  Container(
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.info, color: Colors.blue, size: 16),
                        SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            isKazakh
                                ? 'Көрсетілген әріпті басыңыз. Әр дұрыс жауап уақыт қосады!'
                                : 'Нажмите указанную букву. Каждый правильный ответ добавляет время!',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue[800],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Клавиатура
                  Container(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.4,
                    ),
                    child: _buildKeyboard(),
                  ),
                  
                  // Кнопки управления
                  Container(
                    margin: EdgeInsets.only(top: 10),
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
                ],
              ),
            ),
            
            // Результаты игры
            if (!_gameActive)
              Container(
                padding: EdgeInsets.all(16),
                margin: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _score > 300 ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _score > 300 ? Colors.green.withOpacity(0.3) : Colors.orange.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      _score > 300 ? Icons.celebration : Icons.speed,
                      size: 50,
                      color: _score > 300 ? Colors.green : Colors.orange,
                    ),
                    SizedBox(height: 8),
                    Text(
                      isKazakh ? 'Ойын аяқталды!' : 'Игра окончена!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: _score > 300 ? Colors.green : Colors.orange,
                      ),
                    ),
                    SizedBox(height: 10),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _buildResultStat('Қорытқы балл', '$_score', Colors.green),
                        _buildResultStat('Дәлдік', '${_accuracy.toStringAsFixed(1)}%', 
                            _accuracy >= 90 ? Colors.green : Colors.orange),
                        _buildResultStat('Макс стрик', '$_maxStreak', Colors.purple),
                        _buildResultStat('Дұрыс жауап', '$_correctCount', Colors.blue),
                      ],
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: GameButton(
                        onPressed: _restartGame,
                        text: isKazakh ? 'Жаңа ойын' : 'Новая игра',
                        color: _score > 300 ? Colors.green : Colors.orange,
                        icon: Icons.play_arrow,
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
        SizedBox(height: 4),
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
  
  Widget _buildMiniStat({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
  
  Widget _buildResultStat(String label, String value, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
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
      icon: Icon(icon, size: 16),
      label: Text(
        text,
        style: TextStyle(fontSize: 13),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 2,
      ),
    );
  }
}