import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class SoundGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const SoundGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _SoundGameScreenState createState() => _SoundGameScreenState();
}

class _SoundGameScreenState extends State<SoundGameScreen> {
  late AudioPlayer _audioPlayer;
  List<Map<String, dynamic>> _soundPairs = [];
  List<String> _options = [];
  String? _currentSound;
  String? _selectedLetter;
  int _score = 0;
  int _currentRound = 0;
  int _totalRounds = 5;
  bool _isPlaying = false;
  bool _showResult = false;
  bool _isCorrect = false;
  late Timer _timer;
  int _timeLeft = 30;
  
  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _initializeGame();
    _startTimer();
  }
  
  @override
  void dispose() {
    _audioPlayer.dispose();
    _timer.cancel();
    super.dispose();
  }
  
  void _initializeGame() {
    // Звуки и буквы (в реальном приложении нужны реальные звуковые файлы)
    _soundPairs = [
      {
        'letter': 'Ә',
        'sound': 'assets/sounds/letter_a.mp3', // Замените на реальный файл
        'description': 'Әуе әрпінің дыбысы',
        'pronunciation': 'Әуе'
      },
      {
        'letter': 'Ң',
        'sound': 'assets/sounds/letter_ng.mp3',
        'description': 'Ыңғай әрпінің дыбысы',
        'pronunciation': 'Ыңғай'
      },
      {
        'letter': 'Ү',
        'sound': 'assets/sounds/letter_u.mp3',
        'description': 'Үй әрпінің дыбысы',
        'pronunciation': 'Үй'
      },
      {
        'letter': 'Қ',
        'sound': 'assets/sounds/letter_q.mp3',
        'description': 'Қала әрпінің дыбысы',
        'pronunciation': 'Қала'
      },
      {
        'letter': 'Ө',
        'sound': 'assets/sounds/letter_o.mp3',
        'description': 'Өзен әрпінің дыбысы',
        'pronunciation': 'Өзен'
      },
    ];
    
    _loadRound();
    _score = 0;
    _currentRound = 0;
    _timeLeft = 30;
    _showResult = false;
  }
  
  void _loadRound() {
    if (_currentRound < _totalRounds) {
      final random = Random();
      final soundPair = _soundPairs[random.nextInt(_soundPairs.length)];
      _currentSound = soundPair['letter'];
      
      // Создаем варианты ответов
      _options = [soundPair['letter']];
      while (_options.length < 4) {
        final randomLetter = _soundPairs[random.nextInt(_soundPairs.length)]['letter'];
        if (!_options.contains(randomLetter)) {
          _options.add(randomLetter);
        }
      }
      _options.shuffle();
      
      _selectedLetter = null;
      _showResult = false;
      _timeLeft = 30;
    }
  }
  
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_showResult) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && !_showResult) {
        _checkAnswer(null);
      }
    });
  }
  
  Future<void> _playSound() async {
    if (_isPlaying) return;
    
    setState(() {
      _isPlaying = true;
    });
    
    try {
      // В реальном приложении:
      // await _audioPlayer.play(AssetSource(_soundPairs.firstWhere(
      //   (pair) => pair['letter'] == _currentSound)['sound']));
      
      // Для демо просто ждем
      await Future.delayed(Duration(seconds: 2));
    } catch (e) {
      print('Ошибка воспроизведения звука: $e');
    }
    
    setState(() {
      _isPlaying = false;
    });
  }
  
  void _selectLetter(String letter) {
    if (_showResult) return;
    
    setState(() {
      _selectedLetter = letter;
    });
    
    _checkAnswer(letter);
  }
  
  void _checkAnswer(String? selectedLetter) {
    _timer.cancel();
    
    final isCorrect = selectedLetter == _currentSound;
    
    setState(() {
      _showResult = true;
      _isCorrect = isCorrect;
      
      if (isCorrect) {
        _score += 50;
        _score += _timeLeft; // Бонус за оставшееся время
      }
    });
    
    Future.delayed(Duration(seconds: 2), () {
      _nextRound();
    });
  }
  
  void _nextRound() {
    setState(() {
      _currentRound++;
      if (_currentRound < _totalRounds) {
        _loadRound();
        _startTimer();
      } else {
        _endGame();
      }
    });
  }
  
  void _endGame() {
    // Игра окончена
  }
  
  void _restartGame() {
    _timer.cancel();
    _initializeGame();
    _startTimer();
  }
  
  Widget _buildSoundButton() {
    final color = Color(widget.game['color']);
    
    return Material(
      elevation: 5,
      borderRadius: BorderRadius.circular(50),
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: _isPlaying ? null : _playSound,
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: _isPlaying ? color.withOpacity(0.3) : color,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              _isPlaying ? Icons.volume_up : Icons.volume_up,
              size: 50,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildLetterOption(String letter) {
    final isSelected = _selectedLetter == letter;
    final isCorrectAnswer = letter == _currentSound;
    final color = Color(widget.game['color']);
    
    Color backgroundColor = Colors.grey[100]!;
    Color textColor = Colors.black87;
    
    if (_showResult) {
      if (isCorrectAnswer) {
        backgroundColor = Colors.green.withOpacity(0.2);
        textColor = Colors.green;
      } else if (isSelected && !isCorrectAnswer) {
        backgroundColor = Colors.red.withOpacity(0.2);
        textColor = Colors.red;
      }
    } else if (isSelected) {
      backgroundColor = color.withOpacity(0.2);
      textColor = color;
    }
    
    return Material(
      elevation: _showResult ? 0 : 3,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _selectLetter(letter),
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _showResult && isCorrectAnswer
                  ? Colors.green
                  : Colors.grey[300]!,
              width: _showResult && isCorrectAnswer ? 2 : 1,
            ),
          ),
          child: Center(
            child: Text(
              letter,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: textColor,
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
                  value: '$_timeLeft',
                  color: _timeLeft > 10 ? Colors.green : Colors.red,
                ),
                _buildStatItem(
                  icon: Icons.score,
                  label: 'Балл',
                  value: '$_score',
                  color: Colors.green,
                ),
                _buildStatItem(
                  icon: Icons.question_answer,
                  label: 'Дөңгелек',
                  value: '${_currentRound + 1}/$_totalRounds',
                  color: Colors.blue,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Инструкция
                  Text(
                    isKazakh
                        ? 'Дыбысты тыңдап, дұрыс әріпті табыңыз'
                        : 'Послушайте звук и найдите правильную букву',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                      // textAlign: TextAlign.center,
                    ),
                  ),
                  
                  SizedBox(height: 40),
                  
                  // Кнопка воспроизведения звука
                  Column(
                    children: [
                      _buildSoundButton(),
                      SizedBox(height: 15),
                      Text(
                        isKazakh ? 'Дыбысты ойнату' : 'Воспроизвести звук',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                      if (_isPlaying)
                        Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(color),
                          ),
                        ),
                    ],
                  ),
                  
                  SizedBox(height: 40),
                  
                  // Результат
                  if (_showResult)
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: _isCorrect
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _isCorrect ? Colors.green : Colors.red,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isCorrect ? Icons.check_circle : Icons.error,
                            color: _isCorrect ? Colors.green : Colors.red,
                          ),
                          SizedBox(width: 10),
                          Text(
                            _isCorrect
                                ? (isKazakh ? 'Дұрыс!' : 'Правильно!')
                                : (isKazakh ? 'Қате!' : 'Неправильно!'),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _isCorrect ? Colors.green : Colors.red,
                            ),
                          ),
                          SizedBox(width: 10),
                          if (!_isCorrect)
                            Text(
                              'Дұрыс жауап: $_currentSound',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                        ],
                      ),
                    ),
                  
                  SizedBox(height: 30),
                  
                  // Варианты букв
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    alignment: WrapAlignment.center,
                    children: _options.map((letter) {
                      return _buildLetterOption(letter);
                    }).toList(),
                  ),
                  
                  SizedBox(height: 30),
                  
                  if (_showResult && _isCorrect && _currentSound != null)
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.info, color: Colors.blue),
                          SizedBox(width: 10),
                          Text(
                            '"$_currentSound" әрпі - ${_soundPairs.firstWhere((pair) => pair['letter'] == _currentSound)['description']}',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.blue[800],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          
          if (_currentRound >= _totalRounds)
            Container(
              padding: EdgeInsets.all(20),
              color: _score > 200 ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
              child: Column(
                children: [
                  Icon(
                    _score > 200 ? Icons.celebration : Icons.self_improvement,
                    size: 60,
                    color: _score > 200 ? Colors.green : Colors.orange,
                  ),
                  SizedBox(height: 10),
                  Text(
                    isKazakh ? 'Ойын аяқталды!' : 'Игра окончена!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _score > 200 ? Colors.green : Colors.orange,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Қорытқы балл: $_score',
                    style: TextStyle(fontSize: 20),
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