import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class WordGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const WordGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _WordGameScreenState createState() => _WordGameScreenState();
}

class _WordGameScreenState extends State<WordGameScreen> {
  List<String> _currentWord = [];
  List<String> _availableLetters = [];
  List<String> _targetWords = [];
  String _currentTarget = '';
  int _score = 0;
  int _level = 1;
  late Timer _timer;
  int _timeLeft = 180;
  bool _gameOver = false;
  bool _levelCompleted = false;
  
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
    // Казахские слова для составления
    _targetWords = [
      'АЛМА', 'ҮЙ', 'КІТАП', 'СУ', 'АДАМ',
      'ҚАЛА', 'ӘКЕ', 'ҚЫЗ', 'БАЛА', 'МЕКТЕП',
      'ҚҰСТАР', 'ӨЗЕН', 'ТАУ', 'ОРМАН', 'ГҮЛ',
      'ЖҮРЕК', 'КӨЗ', 'ҚОЛ', 'АЯҚ', 'БАС'
    ];
    
    _loadLevel();
    _score = 0;
    _timeLeft = 180;
    _gameOver = false;
    _levelCompleted = false;
  }
  
  void _loadLevel() {
    final random = Random();
    _currentTarget = _targetWords[random.nextInt(_targetWords.length)];
    
    // Разбиваем слово на буквы и перемешиваем
    _availableLetters = _currentTarget.split('');
    _availableLetters.shuffle(random);
    
    // Добавляем несколько лишних букв
    final extraLetters = ['А', 'Б', 'Қ', 'С', 'Т', 'Ү', 'Ө', 'Ң'];
    for (int i = 0; i < 3; i++) {
      _availableLetters.add(extraLetters[random.nextInt(extraLetters.length)]);
    }
    _availableLetters.shuffle(random);
    
    _currentWord = [];
  }
  
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_gameOver && !_levelCompleted) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && !_gameOver) {
        _endGame();
      }
    });
  }
  
  void _addLetter(String letter) {
    if (_currentWord.length < _currentTarget.length) {
      setState(() {
        _currentWord.add(letter);
      });
      _checkWord();
    }
  }
  
  void _removeLetter() {
    if (_currentWord.isNotEmpty) {
      setState(() {
        _currentWord.removeLast();
      });
    }
  }
  
  void _checkWord() {
    final current = _currentWord.join();
    
    if (current == _currentTarget) {
      // Слово угадано
      setState(() {
        _levelCompleted = true;
        _score += _currentTarget.length * 20;
        _score += _timeLeft; // Бонус за оставшееся время
      });
      
      _timer.cancel();
      
      Future.delayed(Duration(seconds: 2), () {
        _nextLevel();
      });
    }
  }
  
  void _nextLevel() {
    setState(() {
      _level++;
      _levelCompleted = false;
      
      if (_level > 5) {
        _endGame(true);
      } else {
        _timeLeft = 180 - (_level * 20); // Меньше времени на следующих уровнях
        _loadLevel();
        _startTimer();
      }
    });
  }
  
  void _endGame([bool isWin = false]) {
    _timer.cancel();
    setState(() {
      _gameOver = true;
      if (isWin) {
        _score += 500; // Бонус за победу
      }
    });
  }
  
  void _restartGame() {
    _timer.cancel();
    setState(() {
      _level = 1;
    });
    _initializeGame();
    _startTimer();
  }
  
  Widget _buildWordDisplay() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Text(
            'Құрастыру керек сөз:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 15),
          Text(
            _currentTarget,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Color(widget.game['color']),
              letterSpacing: 5,
            ),
          ),
          SizedBox(height: 20),
          Divider(),
          SizedBox(height: 10),
          Text(
            'Сіздің сөзіңіз:',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 15),
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Center(
              child: Text(
                _currentWord.join(),
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  letterSpacing: 3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildLetterButton(String letter) {
    final isUsed = !_availableLetters.contains(letter);
    final color = Color(widget.game['color']);
    
    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: isUsed ? null : () => _addLetter(letter),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: isUsed ? Colors.grey[200] : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isUsed ? Colors.grey[300]! : color,
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              letter,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isUsed ? Colors.grey[400] : color,
              ),
            ),
          ),
        ),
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
                  label: 'Уақыт',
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
                  icon: Icons.star,
                  label: 'Деңгей',
                  value: '$_level/5',
                  color: Colors.orange,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  if (_levelCompleted)
                    Container(
                      padding: EdgeInsets.all(15),
                      margin: EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              isKazakh 
                                  ? 'Тамаша! Сөз дұрыс құрастырылды!'
                                  : 'Отлично! Слово составлено правильно!',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.green[800],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  _buildWordDisplay(),
                  
                  SizedBox(height: 30),
                  
                  // Доступные буквы
                  Text(
                    'Қолжетімді әріптер:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: _availableLetters.map((letter) {
                      return _buildLetterButton(letter);
                    }).toList(),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Управление
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GameButton(
                        onPressed: _removeLetter,
                        text: 'Өшіру',
                        color: Colors.red,
                        icon: Icons.backspace,
                      ),
                      SizedBox(width: 20),
                      GameButton(
                        onPressed: () {
                          if (!_gameOver && !_levelCompleted) {
                            _availableLetters.shuffle();
                            setState(() {});
                          }
                        },
                        text: 'Араластыру',
                        color: Colors.blue,
                        icon: Icons.shuffle,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          if (_gameOver)
            Container(
              padding: EdgeInsets.all(20),
              color: _score > 500 ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
              child: Column(
                children: [
                  Icon(
                    _score > 500 ? Icons.celebration : Icons.school,
                    size: 60,
                    color: _score > 500 ? Colors.green : Colors.red,
                  ),
                  SizedBox(height: 10),
                  Text(
                    _score > 500 
                        ? (isKazakh ? 'Жеңіс!' : 'Победа!')
                        : (isKazakh ? 'Ойын аяқталды' : 'Игра окончена'),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _score > 500 ? Colors.green : Colors.red,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Қорытқы балл: $_score',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 20),
                  GameButton(
                    onPressed: _restartGame,
                    text: isKazakh ? 'Қайта бастау' : 'Начать заново',
                    color: color,
                    icon: Icons.replay,
                  ),
                ],
              ),
            ),
        ],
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
        Icon(icon, color: color, size: 24),
        SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}