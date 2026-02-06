import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class VocabularyGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const VocabularyGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _VocabularyGameScreenState createState() => _VocabularyGameScreenState();
}

class _VocabularyGameScreenState extends State<VocabularyGameScreen> {
  List<Map<String, dynamic>> _words = [];
  Map<String, dynamic>? _currentWord;
  List<String> _options = [];
  String? _selectedMeaning;
  int _score = 0;
  int _currentRound = 0;
  int _totalRounds = 8;
  bool _showResult = false;
  bool _isCorrect = false;
  late Timer _timer;
  int _timeLeft = 45;
  
  final List<Map<String, dynamic>> _kazakhVocabulary = [
    {
      'word': 'ӘКЕ',
      'meaning': 'Әке - баланың әкесі, әке',
      'example': 'Менің әкем мұғалім.',
      'category': 'Отбасы'
    },
    {
      'word': 'ӘЖЕ',
      'meaning': 'Әже - баланың әжесі, әже',
      'example': 'Менің әжем көп әңгіме айтады.',
      'category': 'Отбасы'
    },
    {
      'word': 'ҮЙ',
      'meaning': 'Үй - адамдар тұратын орын',
      'example': 'Біздің үй қаланың ортасында.',
      'category': 'Тұрғын үй'
    },
    {
      'word': 'МЕКТЕП',
      'meaning': 'Мектеп - балалар білім алатын орын',
      'example': 'Мен мектепке бардым.',
      'category': 'Білім'
    },
    {
      'word': 'КІТАП',
      'meaning': 'Кітап - оқуға арналған басылым',
      'example': 'Мен кітап оқуды жақсы көремін.',
      'category': 'Білім'
    },
    {
      'word': 'АЛМА',
      'meaning': 'Алма - бір жеміс түрі',
      'example': 'Алма денсаулыққа пайдалы.',
      'category': 'Тағам'
    },
    {
      'word': 'СУ',
      'meaning': 'Су - өмір үшін қажетті сұйықтық',
      'example': 'Күн сайын көп су ішкен жөн.',
      'category': 'Тағам'
    },
    {
      'word': 'ҚАЛА',
      'meaning': 'Қала - үлкен елді мекен',
      'example': 'Астана - Қазақстанның астанасы.',
      'category': 'География'
    },
    {
      'word': 'ӨЗЕН',
      'meaning': 'Өзен - су ағып жатқан табиғи арна',
      'example': 'Ертіс өзені ұзын өзен.',
      'category': 'География'
    },
    {
      'word': 'ТАУ',
      'meaning': 'Тау - жер бетінің биік бөлігі',
      'example': 'Алтай таулары әдемі.',
      'category': 'География'
    },
    {
      'word': 'ГҮЛ',
      'meaning': 'Гүл - өсімдіктің гүлі',
      'example': 'Раушан гүлі өте әдемі.',
      'category': 'Өсімдіктер'
    },
    {
      'word': 'ҚҰС',
      'meaning': 'Құс - қанатты жануар',
      'example': 'Қарға ақылды құс.',
      'category': 'Жануарлар'
    },
  ];
  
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
    _words = List.from(_kazakhVocabulary)..shuffle(random);
    _words = _words.take(_totalRounds).toList();
    
    _loadRound();
    _score = 0;
    _currentRound = 0;
    _timeLeft = 45;
    _showResult = false;
  }
  
  void _loadRound() {
    if (_currentRound < _words.length) {
      _currentWord = _words[_currentRound];
      
      // Создаем варианты ответов
      _options = [_currentWord!['meaning']];
      while (_options.length < 4) {
        final randomWord = _kazakhVocabulary[Random().nextInt(_kazakhVocabulary.length)];
        if (!_options.contains(randomWord['meaning'])) {
          _options.add(randomWord['meaning']);
        }
      }
      _options.shuffle(Random());
      
      _selectedMeaning = null;
      _showResult = false;
      _timeLeft = 45;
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
  
  void _selectMeaning(String meaning) {
    if (_showResult) return;
    
    setState(() {
      _selectedMeaning = meaning;
    });
    
    _checkAnswer(meaning);
  }
  
  void _checkAnswer(String? selectedMeaning) {
    _timer.cancel();
    
    final isCorrect = selectedMeaning == _currentWord!['meaning'];
    
    setState(() {
      _showResult = true;
      _isCorrect = isCorrect;
      
      if (isCorrect) {
        _score += 100;
        _score += _timeLeft * 2; // Бонус за оставшееся время
      }
    });
    
    Future.delayed(Duration(seconds: 3), () {
      _nextRound();
    });
  }
  
  void _nextRound() {
    setState(() {
      _currentRound++;
      if (_currentRound < _words.length) {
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
  
  Widget _buildWordCard() {
    final color = Color(widget.game['color']);
    
    return Card(
      margin: EdgeInsets.all(20),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          children: [
            // Таймер
            LinearProgressIndicator(
              value: _timeLeft / 45,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                _timeLeft > 15 ? Colors.green : Colors.red,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Қалған уақыт: $_timeLeft секунд',
              style: TextStyle(
                fontSize: 14,
                color: _timeLeft > 15 ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 25),
            
            // Слово
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: color),
              ),
              child: Text(
                _currentWord!['word'],
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: color,
                  letterSpacing: 3,
                ),
              ),
            ),
            
            SizedBox(height: 15),
            
            // Категория
            Chip(
              label: Text(
                _currentWord!['category'],
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              backgroundColor: color,
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            ),
            
            SizedBox(height: 30),
            
            Text(
              'Бұл сөздің мағынасын табыңыз:',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildMeaningOption(String meaning) {
    final isSelected = _selectedMeaning == meaning;
    final isCorrectAnswer = meaning == _currentWord!['meaning'];
    final color = Color(widget.game['color']);
    
    Color backgroundColor = Colors.grey[100]!;
    Color textColor = Colors.black87;
    IconData? icon;
    Color iconColor = Colors.transparent;
    
    if (_showResult) {
      if (isCorrectAnswer) {
        backgroundColor = Colors.green.withOpacity(0.2);
        textColor = Colors.green;
        icon = Icons.check_circle;
        iconColor = Colors.green;
      } else if (isSelected && !isCorrectAnswer) {
        backgroundColor = Colors.red.withOpacity(0.2);
        textColor = Colors.red;
        icon = Icons.error;
        iconColor = Colors.red;
      }
    } else if (isSelected) {
      backgroundColor = color.withOpacity(0.2);
      textColor = color;
    }
    
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      child: Material(
        elevation: _showResult ? 0 : 3,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () => _selectMeaning(meaning),
          child: Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: _showResult && isCorrectAnswer
                    ? Colors.green
                    : Colors.grey[300]!,
                width: _showResult && isCorrectAnswer ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                if (icon != null)
                  Icon(icon, color: iconColor, size: 24),
                SizedBox(width: icon != null ? 15 : 0),
                Expanded(
                  child: Text(
                    meaning,
                    style: TextStyle(
                      fontSize: 16,
                      color: textColor,
                      height: 1.4,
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
                  color: _timeLeft > 15 ? Colors.green : Colors.red,
                ),
                _buildStatItem(
                  icon: Icons.score,
                  label: 'Балл',
                  value: '$_score',
                  color: Colors.green,
                ),
                _buildStatItem(
                  icon: Icons.book,
                  label: 'Сөз',
                  value: '${_currentRound + 1}/${_words.length}',
                  color: Colors.blue,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildWordCard(),
                  
                  // Варианты ответов
                  ..._options.map((meaning) => _buildMeaningOption(meaning)),
                  
                  if (_showResult)
                    Container(
                      margin: EdgeInsets.all(20),
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _isCorrect
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: _isCorrect ? Colors.green : Colors.red,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _isCorrect ? Icons.check_circle : Icons.error,
                                color: _isCorrect ? Colors.green : Colors.red,
                                size: 30,
                              ),
                              SizedBox(width: 10),
                              Text(
                                _isCorrect
                                    ? (isKazakh ? 'Дұрыс!' : 'Правильно!')
                                    : (isKazakh ? 'Қате!' : 'Неправильно!'),
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: _isCorrect ? Colors.green : Colors.red,
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: 15),
                          
                          if (!_isCorrect)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Дұрыс жауап:',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  _currentWord!['meaning'],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.green,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          
                          SizedBox(height: 15),
                          
                          Text(
                            'Мысалы:',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            '"${_currentWord!['example']}"',
                            style: TextStyle(
                              fontSize: 16,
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
          
          if (_currentRound >= _words.length)
            Container(
              padding: EdgeInsets.all(20),
              color: _score > 500 ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
              child: Column(
                children: [
                  Icon(
                    _score > 500 ? Icons.celebration : Icons.school,
                    size: 60,
                    color: _score > 500 ? Colors.green : Colors.orange,
                  ),
                  SizedBox(height: 10),
                  Text(
                    isKazakh ? 'Ойын аяқталды!' : 'Игра окончена!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _score > 500 ? Colors.green : Colors.orange,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Сіз ${_words.length} сөздің ${(_score / 100).toInt()} мағынасын білдіңіз',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Қорытқы балл: $_score',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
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
          
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              isKazakh
                  ? 'Сөздің дұрыс мағынасын таңдаңыз'
                  : 'Выберите правильное значение слова',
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