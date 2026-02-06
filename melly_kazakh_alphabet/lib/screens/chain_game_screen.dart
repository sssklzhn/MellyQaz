import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class ChainGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const ChainGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _ChainGameScreenState createState() => _ChainGameScreenState();
}

class _ChainGameScreenState extends State<ChainGameScreen> {
  List<String> _wordChain = [];
  String _currentWord = '';
  String _lastLetter = '';
  List<String> _usedWords = [];
  int _score = 0;
  int _chainLength = 0;
  late Timer _timer;
  int _timeLeft = 120;
  bool _gameActive = true;
  List<String> _suggestions = [];
  List<String> _kazakhWords = [
    'АЛМА', 'АДАМ', 'АЯҚ', 'АУА', 'АРҚА',
    'БАЛА', 'БАС', 'БАҚ', 'БАЛ', 'БӨЛМЕ',
    'ҚАЛА', 'ҚЫЗ', 'ҚОЛ', 'ҚАН', 'ҚҰС',
    'ҮЙ', 'ҮН', 'ҮШ', 'ҮРЛЕУ', 'ҮЛГІ',
    'ӘКЕ', 'ӘЖЕ', 'ӘН', 'ӘУЕ', 'ӘДЕМІ',
    'ӨЗЕН', 'ӨНЕР', 'ӨМІР', 'ӨСІМДІК', 'ӨРКЕН',
    'МЕКТЕП', 'МӘСЕЛЕ', 'МӨЛШЕР', 'МҰҒАЛІМ', 'МАҚАЛА',
    'КІТАП', 'КӨЛ', 'КӨШЕ', 'КӨПІР', 'КҮН',
    'СУ', 'СӨЗ', 'САҒАТ', 'СЫНЫП', 'СҮЙЕК',
    'ТАУ', 'ТҮС', 'ТІЛ', 'ТӘУЕЛСІЗ', 'ТАРИХ'
  ];
  
  @override
  void initState() {
    super.initState();
    _startNewChain();
    _startTimer();
  }
  
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  
  void _startNewChain() {
    final random = Random();
    _currentWord = _kazakhWords[random.nextInt(_kazakhWords.length)];
    _lastLetter = _currentWord[_currentWord.length - 1];
    _wordChain = [_currentWord];
    _usedWords = [_currentWord];
    _score = 0;
    _chainLength = 1;
    _gameActive = true;
    _timeLeft = 120;
    _generateSuggestions();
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
  
  void _generateSuggestions() {
    final suggestions = _kazakhWords.where((word) {
      return word[0] == _lastLetter && 
             !_usedWords.contains(word) &&
             word.length > 2;
    }).toList();
    
    final random = Random();
    suggestions.shuffle(random);
    _suggestions = suggestions.take(3).toList();
    
    // Если предложений мало, добавляем случайные слова
    while (_suggestions.length < 3) {
      final randomWord = _kazakhWords[random.nextInt(_kazakhWords.length)];
      if (!_suggestions.contains(randomWord) && !_usedWords.contains(randomWord)) {
        _suggestions.add(randomWord);
      }
    }
  }
  
  void _submitWord(String word) {
    if (!_gameActive) return;
    
    if (word[0] != _lastLetter) {
      _showError('Сөз "${_lastLetter}" әрпінен басталуы керек');
      return;
    }
    
    if (_usedWords.contains(word)) {
      _showError('Бұл сөз бұрын қолданылған');
      return;
    }
    
    if (word.length < 2) {
      _showError('Сөз ең аз екі әріптен тұруы керек');
      return;
    }
    
    setState(() {
      _wordChain.add(word);
      _currentWord = word;
      _lastLetter = word[word.length - 1];
      _usedWords.add(word);
      _chainLength++;
      
      // Начисляем баллы
      _score += word.length * 10;
      _score += _timeLeft ~/ 10; // Бонус за время
      
      _timeLeft += 15; // Добавляем время за правильное слово
      if (_timeLeft > 180) _timeLeft = 180; // Максимум 3 минуты
      
      _generateSuggestions();
    });
  }
  
  void _submitCustomWord() {
    showDialog(
      context: context,
      builder: (context) {
        final TextEditingController controller = TextEditingController();
        return AlertDialog(
          title: Text('Өз сөзіңізді енгізіңіз'),
          content: TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              hintText: 'Қазақша сөз енгізіңіз',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) {
              _processCustomWord(value.toUpperCase());
              Navigator.pop(context);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Болдырмау'),
            ),
            ElevatedButton(
              onPressed: () {
                _processCustomWord(controller.text.toUpperCase());
                Navigator.pop(context);
              },
              child: Text('Қосу'),
            ),
          ],
        );
      },
    );
  }
  
  void _processCustomWord(String word) {
    if (word.isEmpty) return;
    
    // Проверяем, что слово состоит из казахских букв
    final kazakhLetters = 'АӘБВГҒДЕЁЖЗИЙКҚЛМНҢОӨПРСТУҰҮФХҺЦЧШЩЪЫІЬЭЮЯ';
    for (var char in word.runes) {
      if (!kazakhLetters.contains(String.fromCharCode(char))) {
        _showError('Тек қазақ әріптерін қолданыңыз');
        return;
      }
    }
    
    _submitWord(word);
  }
  
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
  }
  
  void _endGame() {
    _timer.cancel();
    setState(() {
      _gameActive = false;
    });
  }
  
  void _restartGame() {
    _timer.cancel();
    _startNewChain();
    _startTimer();
  }
  
  Widget _buildWordChain() {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Сөздер тізбегі:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _wordChain.asMap().entries.map((entry) {
              final index = entry.key;
              final word = entry.value;
              final color = Color(widget.game['color']);
              
              return Chip(
                label: Text(
                  word,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: index == _wordChain.length - 1 ? color : Colors.black87,
                  ),
                ),
                backgroundColor: index == _wordChain.length - 1 
                    ? color.withOpacity(0.1) 
                    : Colors.white,
                side: BorderSide(
                  color: index == _wordChain.length - 1 ? color : Colors.grey[300]!,
                ),
                shape: StadiumBorder(),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
  
  Widget _buildCurrentState() {
    final color = Color(widget.game['color']);
    
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            'Соңғы сөз:',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 10),
          Text(
            _currentWord,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 15),
          Divider(),
          SizedBox(height: 10),
          Text(
            'Келесі сөз осы әріптен басталуы керек:',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 10),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                _lastLetter,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSuggestionButton(String word) {
    final color = Color(widget.game['color']);
    
    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => _submitWord(word),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.5)),
          ),
          child: Column(
            children: [
              Text(
                word,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              SizedBox(height: 5),
              Text(
                '(${word.length} әріп)',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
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
                  icon: Icons.link,
                  label: 'Ұзындық',
                  value: '$_chainLength',
                  color: Colors.blue,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  // Инструкция
                  Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.only(bottom: 20),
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
                                ? 'Әрбір жаңа сөз алдыңғы сөздің соңғы әрпінен басталуы керек'
                                : 'Каждое новое слово должно начинаться с последней буквы предыдущего слова',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue[800],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  _buildWordChain(),
                  
                  SizedBox(height: 20),
                  
                  _buildCurrentState(),
                  
                  SizedBox(height: 30),
                  
                  // Подсказки
                  Text(
                    'Ұсынылған сөздер:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    alignment: WrapAlignment.center,
                    children: _suggestions.map((word) {
                      return _buildSuggestionButton(word);
                    }).toList(),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Кнопка для своего слова
                  GameButton(
                    onPressed: _submitCustomWord,
                    text: isKazakh ? 'Өз сөзіңізді енгізіңіз' : 'Ввести своё слово',
                    color: color,
                    icon: Icons.edit,
                  ),
                ],
              ),
            ),
          ),
          
          if (!_gameActive)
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
                    'Сіз $_chainLength сөзден тұратын тізбек құрдыңыз',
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
                    text: isKazakh ? 'Жаңа тізбек' : 'Новая цепочка',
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