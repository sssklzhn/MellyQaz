import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:math';
import 'dart:async'; // Для Timer

class QuizGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const QuizGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _QuizGameScreenState createState() => _QuizGameScreenState();
}

class _QuizGameScreenState extends State<QuizGameScreen> {
  List<Map<String, dynamic>> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  String? _selectedAnswer;
  bool _showResult = false;
  bool _isAnswered = false;
  late Timer _timer;
  int _timeLeft = 30;
  List<bool> _answerStates = [false, false, false, false];
  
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
    // Создаем вопросы по казахскому языку
    _questions = [
      {
        'question': 'Қазақ тілінде қанша әріп бар?',
        'answers': ['28', '33', '42', '38'],
        'correct': 2, // 42
        'explanation': 'Қазіргі қазақ әліпбиінде 42 әріп бар',
      },
      {
        'question': '"Ә" әрпі қалай аталады?',
        'answers': ['Әуелік', 'Төменгі-алдыңғы', 'Дөңгелек', 'Жіңішке'],
        'correct': 1, // Төменгі-алдыңғы
        'explanation': '"Ә" - төменгі-алдыңғы жазық дауыссыз әріп',
      },
      {
        'question': 'Қайсы әріп қазақ тіліндегі ерекше әріптердің бірі?',
        'answers': ['Ғ', 'Ц', 'Щ', 'Ъ'],
        'correct': 0, // Ғ
        'explanation': '"Ғ" әрпі қазақ тіліне тән ерекше әріп',
      },
      {
        'question': '"Ң" әрпінің дыбысы қалай шығарылады?',
        'answers': ['Тіл арқылы', 'Ерін арқылы', 'Көмейден', 'Тіс арқылы'],
        'correct': 2, // Көмейден
        'explanation': '"Ң" - көмей дауыссызы',
      },
      {
        'question': 'Қазақ тілінде қанша дауысты әріп бар?',
        'answers': ['9', '12', '15', '18'],
        'correct': 0, // 9
        'explanation': 'Қазақ тілінде 9 дауысты әріп бар',
      },
    ];
    
    _questions.shuffle();
    _timeLeft = 30;
    _score = 0;
    _currentQuestionIndex = 0;
    _selectedAnswer = null;
    _showResult = false;
    _isAnswered = false;
    _answerStates = [false, false, false, false];
  }
  
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_isAnswered) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && !_isAnswered) {
        _checkAnswer(null);
      }
    });
  }
  
  void _checkAnswer(int? answerIndex) {
    if (_isAnswered) return;
    
    setState(() {
      _isAnswered = true;
      _selectedAnswer = answerIndex != null ? _questions[_currentQuestionIndex]['answers'][answerIndex] : null;
      
      if (answerIndex == _questions[_currentQuestionIndex]['correct']) {
        _score += 20;
        _answerStates[answerIndex!] = true;
      } else if (answerIndex != null) {
        _answerStates[answerIndex] = true;
      }
    });
    
    Future.delayed(Duration(seconds: 2), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _timeLeft = 30;
          _selectedAnswer = null;
          _isAnswered = false;
          _answerStates = [false, false, false, false];
        });
      } else {
        setState(() {
          _showResult = true;
        });
        _timer.cancel();
      }
    });
  }
  
  void _restartGame() {
    _timer.cancel();
    _initializeGame();
    _startTimer();
  }
  
  Widget _buildQuestionCard() {
    final currentQuestion = _questions[_currentQuestionIndex];
    
    return Card(
      margin: EdgeInsets.all(20),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Таймер
            LinearProgressIndicator(
              value: _timeLeft / 30,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                _timeLeft > 10 ? Colors.green : Colors.red,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Қалған уақыт: $_timeLeft секунд',
              style: TextStyle(
                fontSize: 14,
                color: _timeLeft > 10 ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 20),
            
            // Вопрос
            Text(
              currentQuestion['question'],
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 30),
            
            // Ответы
            ...List.generate(4, (index) {
              final answer = currentQuestion['answers'][index];
              final isCorrect = index == currentQuestion['correct'];
              final isSelected = _selectedAnswer == answer;
              
              Color bgColor = Colors.grey[100]!;
              Color textColor = Colors.black87;
              
              if (_isAnswered) {
                if (isCorrect) {
                  bgColor = Colors.green.withOpacity(0.2);
                  textColor = Colors.green;
                } else if (isSelected && !isCorrect) {
                  bgColor = Colors.red.withOpacity(0.2);
                  textColor = Colors.red;
                }
              }
              
              return Container(
                margin: EdgeInsets.only(bottom: 12),
                child: Material(
                  borderRadius: BorderRadius.circular(12),
                  elevation: _isAnswered ? 0 : 2,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _checkAnswer(index),
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _isAnswered && isCorrect 
                              ? Colors.green 
                              : Colors.grey[300]!,
                          width: _isAnswered && isCorrect ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _isAnswered
                                  ? (isCorrect ? Colors.green : Colors.red)
                                  : Colors.blue,
                            ),
                            child: Center(
                              child: Text(
                                '${String.fromCharCode(65 + index)}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              answer,
                              style: TextStyle(
                                fontSize: 16,
                                color: textColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          if (_isAnswered && isCorrect)
                            Icon(Icons.check_circle, color: Colors.green),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            
            if (_isAnswered && currentQuestion['explanation'] != null)
              Container(
                margin: EdgeInsets.only(top: 20),
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info, color: Colors.blue, size: 24),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        currentQuestion['explanation'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue[800],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildResultScreen() {
    final color = Color(widget.game['color']);
    
    return Center(
      child: Card(
        margin: EdgeInsets.all(20),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _score >= 60 ? Icons.celebration : Icons.school,
                size: 80,
                color: _score >= 60 ? Colors.green : color,
              ),
              SizedBox(height: 20),
              Text(
                _score >= 60 ? 'Тамаша!' : 'Жарайсың!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: _score >= 60 ? Colors.green : color,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Сіздің нәтижеңіз:',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(height: 5),
              Text(
                '$_score/${_questions.length * 20}',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Сіз ${_questions.length} сұрақтың ${(_score / 20).toInt()} дұрыс жауап бердіңіз',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GameButton(
                    onPressed: _restartGame,
                    text: 'Қайта ойнау',
                    color: color,
                    icon: Icons.replay,
                  ),
                  GameButton(
                    onPressed: () => Navigator.pop(context),
                    text: 'Аяқтау',
                    color: Colors.grey,
                    icon: Icons.exit_to_app,
                  ),
                ],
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
                  icon: Icons.question_answer,
                  label: 'Сұрақ',
                  value: '${_currentQuestionIndex + 1}/${_questions.length}',
                  color: Colors.blue,
                ),
                _buildStatItem(
                  icon: Icons.score,
                  label: 'Балл',
                  value: '$_score',
                  color: Colors.green,
                ),
                _buildStatItem(
                  icon: Icons.timer,
                  label: 'Уақыт',
                  value: '$_timeLeft',
                  color: _timeLeft > 10 ? Colors.green : Colors.red,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: _showResult
                ? _buildResultScreen()
                : _buildQuestionCard(),
          ),
          
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              isKazakh
                  ? 'Дұрыс жауапты таңдаңыз. Әр дұрыс жауап 20 балл береді!'
                  : 'Выберите правильный ответ. Каждый правильный ответ дает 20 баллов!',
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