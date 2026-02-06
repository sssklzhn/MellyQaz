import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class PuzzleGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const PuzzleGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _PuzzleGameScreenState createState() => _PuzzleGameScreenState();
}

class _PuzzleGameScreenState extends State<PuzzleGameScreen> {
  List<String> _puzzlePieces = [];
  List<String> _currentOrder = [];
  String _targetLetter = '';
  int _score = 0;
  int _moves = 0;
  late Timer _timer;
  int _timeLeft = 180;
  bool _puzzleSolved = false;
  List<String> _kazakhLetters = ['Ә', 'І', 'Ң', 'Ғ', 'Ү', 'Ұ', 'Қ', 'Ө', 'Һ'];
  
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
    final random = Random();
    _targetLetter = _kazakhLetters[random.nextInt(_kazakhLetters.length)];
    
    // Разбиваем букву на части (для демо используем сегменты)
    _puzzlePieces = _createPuzzlePieces(_targetLetter);
    _currentOrder = List.from(_puzzlePieces)..shuffle(random);
    
    _score = 0;
    _moves = 0;
    _timeLeft = 180;
    _puzzleSolved = false;
  }
  
  List<String> _createPuzzlePieces(String letter) {
    // Для демо создаем "части" буквы
    switch (letter) {
      case 'Ә':
        return ['Ә_1', 'Ә_2', 'Ә_3', 'Ә_4'];
      case 'І':
        return ['І_1', 'І_2', 'І_3'];
      case 'Ң':
        return ['Ң_1', 'Ң_2', 'Ң_3', 'Ң_4'];
      case 'Ғ':
        return ['Ғ_1', 'Ғ_2', 'Ғ_3'];
      case 'Ү':
        return ['Ү_1', 'Ү_2', 'Ү_3'];
      case 'Ұ':
        return ['Ұ_1', 'Ұ_2', 'Ұ_3', 'Ұ_4'];
      case 'Қ':
        return ['Қ_1', 'Қ_2', 'Қ_3'];
      case 'Ө':
        return ['Ө_1', 'Ө_2', 'Ө_3'];
      case 'Һ':
        return ['Һ_1', 'Һ_2', 'Һ_3'];
      default:
        return ['A_1', 'A_2', 'A_3'];
    }
  }
  
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_puzzleSolved) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && !_puzzleSolved) {
        _gameOver();
      }
    });
  }
  
  void _swapPieces(int index1, int index2) {
    if (_puzzleSolved) return;
    
    setState(() {
      final temp = _currentOrder[index1];
      _currentOrder[index1] = _currentOrder[index2];
      _currentOrder[index2] = temp;
      _moves++;
    });
    
    _checkSolution();
  }
  
  void _checkSolution() {
    bool isSolved = true;
    for (int i = 0; i < _puzzlePieces.length; i++) {
      if (_currentOrder[i] != _puzzlePieces[i]) {
        isSolved = false;
        break;
      }
    }
    
    if (isSolved) {
      _puzzleSolved = true;
      _timer.cancel();
      
      // Начисляем баллы
      setState(() {
        _score = 500 - (_moves * 10) + _timeLeft;
        if (_score < 100) _score = 100;
      });
    }
  }
  
  void _gameOver() {
    _timer.cancel();
    // Можно добавить сообщение
  }
  
  void _restartGame() {
    _timer.cancel();
    _initializeGame();
    _startTimer();
  }
  
  void _hint() {
    if (_puzzleSolved) return;
    
    // Находим первую неправильно расположенную часть
    for (int i = 0; i < _puzzlePieces.length; i++) {
      if (_currentOrder[i] != _puzzlePieces[i]) {
        final correctIndex = _currentOrder.indexOf(_puzzlePieces[i]);
        _swapPieces(i, correctIndex);
        break;
      }
    }
  }
  
  Widget _buildPuzzlePiece(String piece, int index) {
    final color = Color(widget.game['color']);
    final isCorrectPosition = piece == _puzzlePieces[index];
    
    return Draggable<String>(
      data: piece,
      feedback: Material(
        elevation: 8,
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color, width: 2),
          ),
          child: Center(
            child: _buildPieceContent(piece, color),
          ),
        ),
      ),
      childWhenDragging: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
      ),
      child: DragTarget<String>(
        onAccept: (data) {
          final fromIndex = _currentOrder.indexOf(data);
          _swapPieces(fromIndex, index);
        },
        builder: (context, candidateData, rejectedData) {
          return Material(
            elevation: 3,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: isCorrectPosition
                    ? Colors.green.withOpacity(0.2)
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isCorrectPosition ? Colors.green : color,
                  width: isCorrectPosition ? 2 : 1,
                ),
              ),
              child: Center(
                child: _buildPieceContent(piece, color),
              ),
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildPieceContent(String piece, Color color) {
    return Text(
      piece.split('_')[0], // Показываем только букву
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }
  
  Widget _buildTargetLetter() {
    final color = Color(widget.game['color']);
    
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
            'Құрастыру керек әріп:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 15),
          Text(
            _targetLetter,
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 10),
          Text(
            _getLetterDescription(_targetLetter),
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
  
  String _getLetterDescription(String letter) {
    switch (letter) {
      case 'Ә': return 'Төменгі-алдыңғы жазық дауыссыз';
      case 'І': return 'Жіңішке дауысты';
      case 'Ң': return 'Көмей дауыссызы';
      case 'Ғ': return 'Күрделі дауыссыз';
      case 'Ү': return 'Төменгі-алдыңғы дөңгелектелген';
      case 'Ұ': return 'Ұзын дөңгелектелген';
      case 'Қ': return 'Күрделі дауыссыз';
      case 'Ө': return 'Төменгі-алдыңғы дөңгелектелген';
      case 'Һ': return 'Көмей дауыссызы';
      default: return 'Қазақ әліпбиінің ерекше әрпі';
    }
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
                  icon: Icons.swap_horiz,
                  label: 'Қимылдар',
                  value: '$_moves',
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
                  _buildTargetLetter(),
                  
                  SizedBox(height: 30),
                  
                  // Инструкция
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info, color: Colors.blue),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            isKazakh
                                ? 'Әріп бөлшектерін дұрыс тәртіпке келтіріңіз'
                                : 'Расставьте части буквы в правильном порядке',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue[800],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 30),
                  
                  // Пазл
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1,
                      ),
                      itemCount: _currentOrder.length,
                      itemBuilder: (context, index) {
                        return _buildPuzzlePiece(_currentOrder[index], index);
                      },
                    ),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Управление
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GameButton(
                        onPressed: _hint,
                        text: isKazakh ? 'Көмек' : 'Подсказка',
                        color: Colors.blue,
                        icon: Icons.lightbulb,
                      ),
                      GameButton(
                        onPressed: _restartGame,
                        text: isKazakh ? 'Қайта бастау' : 'Начать заново',
                        color: color,
                        icon: Icons.replay,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          if (_puzzleSolved)
            Container(
              padding: EdgeInsets.all(20),
              color: Colors.green.withOpacity(0.1),
              child: Column(
                children: [
                  Icon(Icons.celebration, size: 50, color: Colors.green),
                  SizedBox(height: 10),
                  Text(
                    isKazakh ? 'Әріп құрастырылды!' : 'Буква собрана!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Сіз $_moves қимылмен жеңдіңіз!',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Балл: $_score',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 20),
                  GameButton(
                    onPressed: _restartGame,
                    text: isKazakh ? 'Келесі әріп' : 'Следующая буква',
                    color: color,
                    icon: Icons.navigate_next,
                  ),
                ],
              ),
            ),
          
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              isKazakh
                  ? 'Бөлшектерді тартып, орнын ауыстырыңыз'
                  : 'Перетаскивайте части, чтобы поменять их местами',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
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