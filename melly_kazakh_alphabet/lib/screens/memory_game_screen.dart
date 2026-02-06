import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import 'dart:async'; // Для Timer

class MemoryGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const MemoryGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _MemoryGameScreenState createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {
  List<String> _cards = [];
  List<bool> _flipped = [];
  List<bool> _matched = [];
  int? _firstCardIndex;
  int? _secondCardIndex;
  int _score = 0;
  int _moves = 0;
  bool _isProcessing = false;
  bool _gameWon = false;
  Duration _timeElapsed = Duration.zero;
  late Timer _timer;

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
    // Получаем данные игры
    final gameData = widget.game['gameData'] ?? {};
    final originalCards = (gameData['cards'] as List<dynamic>?)?.map((e) => e.toString()).toList() 
        ?? ['Ә', 'І', 'Ң', 'Ғ', 'Ү', 'Ұ', 'Қ', 'Ө'];
    
    // Создаем пары карточек
    _cards = [...originalCards, ...originalCards];
    _cards.shuffle();
    
    _flipped = List.generate(_cards.length, (_) => false);
    _matched = List.generate(_cards.length, (_) => false);
    
    _score = 0;
    _moves = 0;
    _gameWon = false;
    _timeElapsed = Duration.zero;
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!_gameWon) {
        setState(() {
          _timeElapsed += Duration(seconds: 1);
        });
      }
    });
  }

  void _flipCard(int index) {
    if (_isProcessing || _flipped[index] || _matched[index] || _gameWon) {
      return;
    }

    setState(() {
      _flipped[index] = true;
      _moves++;
    });

    if (_firstCardIndex == null) {
      _firstCardIndex = index;
    } else {
      _secondCardIndex = index;
      _checkForMatch();
    }
  }

  void _checkForMatch() {
    if (_firstCardIndex != null && _secondCardIndex != null) {
      _isProcessing = true;
      
      final firstCard = _cards[_firstCardIndex!];
      final secondCard = _cards[_secondCardIndex!];
      
      if (firstCard == secondCard) {
        // Карточки совпали
        Future.delayed(Duration(milliseconds: 500), () {
          setState(() {
            _matched[_firstCardIndex!] = true;
            _matched[_secondCardIndex!] = true;
            _score += 50;
          });
          _checkGameWin();
          _resetSelection();
        });
      } else {
        // Карточки не совпали
        Future.delayed(Duration(milliseconds: 1000), () {
          setState(() {
            _flipped[_firstCardIndex!] = false;
            _flipped[_secondCardIndex!] = false;
          });
          _resetSelection();
        });
      }
    }
  }

  void _resetSelection() {
    setState(() {
      _firstCardIndex = null;
      _secondCardIndex = null;
      _isProcessing = false;
    });
  }

  void _checkGameWin() {
    if (_matched.every((element) => element)) {
      setState(() {
        _gameWon = true;
        _score += 100; // Бонус за победу
      });
      _timer.cancel();
    }
  }

  void _restartGame() {
    _timer.cancel();
    _initializeGame();
    _startTimer();
  }

  String _formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isKazakh = languageProvider.language == 'kazakh';
    final color = Color(widget.game['color']);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isKazakh 
              ? widget.game['title']['kazakh']
              : widget.game['title']['russian'],
        ),
        backgroundColor: color,
        actions: [
          IconButton(
            icon: Icon(Icons.restart_alt),
            onPressed: _restartGame,
            tooltip: isKazakh ? 'Қайта бастау' : 'Перезапуск',
          ),
        ],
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
        child: Column(
          children: [
            // Статистика игры
            Container(
              padding: EdgeInsets.all(16),
              color: color.withOpacity(0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(
                    icon: Icons.timer,
                    label: isKazakh ? 'Уақыт' : 'Время',
                    value: _formatTime(_timeElapsed),
                    color: Colors.blue,
                  ),
                  _buildStatItem(
                    icon: Icons.score,
                    label: isKazakh ? 'Балл' : 'Баллы',
                    value: '$_score',
                    color: Colors.green,
                  ),
                  _buildStatItem(
                    icon: Icons.touch_app,
                    label: isKazakh ? 'Қимыл' : 'Ходы',
                    value: '$_moves',
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
            
            // Поле с карточками
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: _cards.length,
                  itemBuilder: (context, index) {
                    return _buildMemoryCard(index, color);
                  },
                ),
              ),
            ),
            
            // Сообщение о победе
            if (_gameWon)
              Container(
                padding: EdgeInsets.all(20),
                color: Colors.green.withOpacity(0.1),
                child: Column(
                  children: [
                    Icon(Icons.celebration, size: 60, color: Colors.green),
                    SizedBox(height: 10),
                    Text(
                      isKazakh ? '🎉 Жеңіс!' : '🎉 Победа!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      isKazakh 
                          ? 'Сіз барлық әріптерді таптыңыз!'
                          : 'Вы нашли все буквы!',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _restartGame,
                      icon: Icon(Icons.replay),
                      label: Text(isKazakh ? 'Қайта ойнау' : 'Играть снова'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        color: color.withOpacity(0.05),
        child: Text(
          isKazakh 
              ? 'Ереже: Карталарды ашып, бірдей әріптерді табыңыз!'
              : 'Правило: Открывайте карточки и находите одинаковые буквы!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[700],
            fontStyle: FontStyle.italic,
          ),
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
        Icon(icon, color: color),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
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

  Widget _buildMemoryCard(int index, Color color) {
    bool isFlipped = _flipped[index];
    bool isMatched = _matched[index];
    
    return GestureDetector(
      onTap: () => _flipCard(index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isMatched 
              ? Colors.green.withOpacity(0.2)
              : isFlipped 
                  ? Colors.white 
                  : color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isMatched ? Colors.green : color.withOpacity(0.3),
            width: isFlipped ? 2 : 1,
          ),
          boxShadow: [
            if (!isFlipped)
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
          ],
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: isFlipped || isMatched
                ? Text(
                    _cards[index],
                    key: ValueKey(_cards[index] + isFlipped.toString()),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isMatched ? Colors.green : color,
                    ),
                  )
                : Icon(
                    Icons.question_mark,
                    size: 28,
                    color: Colors.white,
                  ),
          ),
        ),
      ),
    );
  }
}