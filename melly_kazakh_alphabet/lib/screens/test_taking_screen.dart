// import 'dart:async'; // Добавьте этот импорт
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/language_provider.dart';

// class TestTakingScreen extends StatefulWidget {
//   final Map<String, dynamic> test;

//   const TestTakingScreen({Key? key, required this.test}) : super(key: key);

//   @override
//   _TestTakingScreenState createState() => _TestTakingScreenState();
// }

// class _TestTakingScreenState extends State<TestTakingScreen> {
//   int _currentQuestionIndex = 0;
//   List<int?> _userAnswers = [];
//   int _timeSpent = 0;
//   bool _testCompleted = false;
//   late List<Map<String, dynamic>> _questions;
//   late Timer _timer;

//   @override
//   void initState() {
//     super.initState();
//     _questions = List<Map<String, dynamic>>.from(widget.test['questions'] ?? []);
//     _userAnswers = List<int?>.filled(_questions.length, null);
    
//     // Запускаем таймер
//     _startTimer();
//   }

//   @override
//   void dispose() {
//     _timer.cancel(); // Отменяем таймер при уничтожении виджета
//     super.dispose();
//   }

//   void _startTimer() {
//     const oneSec = Duration(seconds: 1);
//     _timer = Timer.periodic(oneSec, (timer) {
//       if (!mounted) {
//         timer.cancel();
//         return;
//       }
      
//       if (_testCompleted) {
//         timer.cancel();
//         return;
//       }
      
//       setState(() {
//         _timeSpent++;
//       });
      
//       // Проверяем лимит времени
//       final duration = widget.test['duration'] ?? 300;
//       if (_timeSpent >= duration) {
//         _submitTest();
//         timer.cancel();
//       }
//     });
//   }

//   void _selectAnswer(int answerIndex) {
//     if (_testCompleted) return;
    
//     setState(() {
//       _userAnswers[_currentQuestionIndex] = answerIndex;
//     });
//   }

//   void _nextQuestion() {
//     if (_currentQuestionIndex < _questions.length - 1) {
//       setState(() {
//         _currentQuestionIndex++;
//       });
//     }
//   }

//   void _previousQuestion() {
//     if (_currentQuestionIndex > 0) {
//       setState(() {
//         _currentQuestionIndex--;
//       });
//     }
//   }

//   void _submitTest() {
//     if (_testCompleted) return;
    
//     setState(() {
//       _testCompleted = true;
//     });
    
//     // Останавливаем таймер
//     _timer.cancel();
    
//     // Здесь будет отправка результатов на сервер
//     _showResults();
//   }

//   void _showResults() {
//     int correctAnswers = 0;
//     int totalScore = 0;
    
//     for (int i = 0; i < _questions.length; i++) {
//       final userAnswer = _userAnswers[i];
//       final correctAnswer = _questions[i]['correctAnswer'];
      
//       if (userAnswer == correctAnswer) {
//         correctAnswers++;
//         totalScore += (_questions[i]['points'] as int? ?? 10); // Исправлено
//       }
//     }
    
//     final percentage = (correctAnswers / _questions.length * 100).round();
//     final passed = percentage >= (widget.test['passingScore'] as int? ?? 70); // Исправлено
    
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         title: Text(passed ? '🎉 Тапсырдыңыз!' : '😔 Қайта байқаңыз'),
//         content: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text('Нәтижелеріңіз:'),
//               const SizedBox(height: 10),
//               Text('Дұрыс жауаптар: $correctAnswers/${_questions.length}'),
//               Text('Баллдар: $totalScore/${widget.test['totalPoints'] ?? 100}'),
//               Text('Пайыз: $percentage%'),
//               Text('Уақыт: $_timeSpent секунд'),
//               const SizedBox(height: 10),
//               Text(passed 
//                 ? 'Сіз тапсырдыңыз! Жарайсыз!'
//                 : 'Сіз тапсыра алмадыңыз. Қайта байқап көріңіз.'
//               ),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context); // Закрыть диалог
//               Navigator.pop(context); // Вернуться к списку тестов
//             },
//             child: const Text('Тамам'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final languageProvider = Provider.of<LanguageProvider>(context);
//     final strings = languageProvider.strings;
//     final isKazakh = strings['language'] == 'kazakh';
    
//     final currentQuestion = _questions[_currentQuestionIndex];
//     final options = List<Map<String, dynamic>>.from(currentQuestion['options'] ?? []);
//     final userAnswer = _userAnswers[_currentQuestionIndex];
    
//     final totalQuestions = _questions.length;
//     final progress = (_currentQuestionIndex + 1) / totalQuestions;
//     final timeLeft = (widget.test['duration'] as int? ?? 300) - _timeSpent; // Исправлено
//     final minutesLeft = timeLeft ~/ 60;
//     final secondsLeft = timeLeft % 60;
//     final hasUnanswered = _userAnswers.any((answer) => answer == null);

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.test['title'][isKazakh ? 'kazakh' : 'russian'] ?? 'Тест'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.timer),
//             onPressed: null,
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Center(
//               child: Text(
//                 '${minutesLeft.toString().padLeft(2, '0')}:${secondsLeft.toString().padLeft(2, '0')}',
//                 style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Прогресс бар
//           LinearProgressIndicator(
//             value: progress,
//             backgroundColor: Colors.grey[200],
//             color: Colors.blue,
//             minHeight: 4,
//           ),
          
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   '${_currentQuestionIndex + 1}/$totalQuestions',
//                   style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 Text(
//                   '${(progress * 100).round()}%',
//                   style: const TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//               ],
//             ),
//           ),
          
//           // Вопрос
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Сұрақ ${_currentQuestionIndex + 1}:',
//                     style: const TextStyle(
//                       fontSize: 16,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     currentQuestion['question'][isKazakh ? 'kazakh' : 'russian'] ?? '',
//                     style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 30),
                  
//                   // Варианты ответов
//                   ...List.generate(options.length, (index) {
//                     final option = options[index];
//                     final isSelected = userAnswer == index;
//                     final optionText = option['text'][isKazakh ? 'kazakh' : 'russian'] ?? '';
                    
//                     return Card(
//                       margin: const EdgeInsets.only(bottom: 12),
//                       color: isSelected ? Colors.blue[50] : Colors.white,
//                       elevation: isSelected ? 4 : 1,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         side: BorderSide(
//                           color: isSelected ? Colors.blue : Colors.transparent,
//                           width: 2,
//                         ),
//                       ),
//                       child: ListTile(
//                         leading: CircleAvatar(
//                           backgroundColor: isSelected ? Colors.blue : Colors.grey[300],
//                           child: Text(
//                             String.fromCharCode(65 + index),
//                             style: TextStyle(
//                               color: isSelected ? Colors.white : Colors.black,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         title: Text(
//                           optionText,
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                           ),
//                         ),
//                         onTap: () => _selectAnswer(index),
//                       ),
//                     );
//                   }),
//                 ],
//               ),
//             ),
//           ),
          
//           // Кнопки навигации
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.grey[50],
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 ElevatedButton.icon(
//                   onPressed: _currentQuestionIndex > 0 ? _previousQuestion : null,
//                   icon: const Icon(Icons.arrow_back),
//                   label: const Text('Артқа'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey[300],
//                     foregroundColor: Colors.black,
//                   ),
//                 ),
                
//                 if (_currentQuestionIndex < totalQuestions - 1)
//                   ElevatedButton.icon(
//                     onPressed: userAnswer != null ? _nextQuestion : null,
//                     icon: const Icon(Icons.arrow_forward),
//                     label: const Text('Келесі'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       foregroundColor: Colors.white,
//                     ),
//                   )
//                 else
//                   ElevatedButton.icon(
//                     onPressed: _submitTest,
//                     icon: const Icon(Icons.send),
//                     label: const Text('Тестті аяқтау'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
      
//       // Плавающая кнопка для отправки
//       floatingActionButton: _testCompleted ? null : FloatingActionButton.extended(
//         onPressed: () {
//           // Проверяем, все ли вопросы отвечены
//           final unanswered = _userAnswers.where((answer) => answer == null).length;
//           if (unanswered > 0) {
//             showDialog(
//               context: context,
//               builder: (context) => AlertDialog(
//                 title: const Text('Сақтандыру'),
//                 content: Text('$unanswered сұраққа жауап бермегенсіз. Сенімдісіз бе?'),
//                 actions: [
//                   TextButton(
//                     onPressed: () => Navigator.pop(context),
//                     child: const Text('Жоқ'),
//                   ),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pop(context);
//                       _submitTest();
//                     },
//                     child: const Text('Иә'),
//                   ),
//                 ],
//               ),
//             );
//           } else {
//             _submitTest();
//           }
//         },
//         icon: const Icon(Icons.done_all),
//         label: Text(hasUnanswered ? 'Аяқтау ($_timeSpent сек)' : 'Тестті аяқтау'),
//         backgroundColor: hasUnanswered ? Colors.orange : Colors.green,
//       ),
//     );
//   }  
// }

// test_taking_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class TestTakingScreen extends StatefulWidget {
  final Map<String, dynamic> test;

  const TestTakingScreen({Key? key, required this.test}) : super(key: key);

  @override
  _TestTakingScreenState createState() => _TestTakingScreenState();
}

class _TestTakingScreenState extends State<TestTakingScreen> {
  int _currentQuestionIndex = 0;
  List<int?> _userAnswers = [];
  int _timeSpent = 0;
  bool _testCompleted = false;
  late List<Map<String, dynamic>> _questions;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _questions = List<Map<String, dynamic>>.from(widget.test['questions'] ?? []);
    _userAnswers = List<int?>.filled(_questions.length, null);
    
    // Запускаем таймер
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel(); // Отменяем таймер при уничтожении виджета
    super.dispose();
  }

  void _startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      
      if (_testCompleted) {
        timer.cancel();
        return;
      }
      
      setState(() {
        _timeSpent++;
      });
      
      // Проверяем лимит времени
      final duration = widget.test['duration'] ?? 300;
      if (_timeSpent >= duration) {
        _submitTest();
        timer.cancel();
      }
    });
  }

  void _selectAnswer(int answerIndex) {
    if (_testCompleted) return;
    
    setState(() {
      _userAnswers[_currentQuestionIndex] = answerIndex;
    });
    
    // Автоматически переходим к следующему вопросу через 1 секунду
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        _nextQuestion();
      } else {
        // Если это последний вопрос, показываем кнопку завершения
        setState(() {});
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }

  void _submitTest() {
    if (_testCompleted) return;
    
    setState(() {
      _testCompleted = true;
    });
    
    // Останавливаем таймер
    _timer.cancel();
    
    // Здесь будет отправка результатов на сервер
    _showResults();
  }

  void _showResults() {
    int correctAnswers = 0;
    int totalScore = 0;
    
    for (int i = 0; i < _questions.length; i++) {
      final userAnswer = _userAnswers[i];
      final correctAnswer = _questions[i]['correctAnswer'];
      
      if (userAnswer == correctAnswer) {
        correctAnswers++;
        totalScore += (_questions[i]['points'] as int? ?? 10);
      }
    }
    
    final percentage = (correctAnswers / _questions.length * 100).round();
    final passed = percentage >= (widget.test['passingScore'] as int? ?? 70);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(passed ? '🎉 Тапсырдыңыз!' : '😔 Қайта байқаңыз'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Нәтижелеріңіз:'),
              const SizedBox(height: 10),
              Text('Дұрыс жауаптар: $correctAnswers/${_questions.length}'),
              Text('Баллдар: $totalScore/${widget.test['totalPoints'] ?? 100}'),
              Text('Пайыз: $percentage%'),
              Text('Уақыт: $_timeSpent секунд'),
              const SizedBox(height: 10),
              Text(passed 
                ? 'Сіз тапсырдыңыз! Жарайсыз!'
                : 'Сіз тапсыра алмадыңыз. Қайта байқап көріңіз.'
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Закрыть диалог
              Navigator.pop(context); // Вернуться к списку тестов
            },
            child: const Text('Тамам'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final strings = languageProvider.strings;
    final isKazakh = strings['language'] == 'kazakh';
    
    final currentQuestion = _questions[_currentQuestionIndex];
    final options = List<Map<String, dynamic>>.from(currentQuestion['options'] ?? []);
    final userAnswer = _userAnswers[_currentQuestionIndex];
    
    final totalQuestions = _questions.length;
    final progress = (_currentQuestionIndex + 1) / totalQuestions;
    final timeLeft = (widget.test['duration'] as int? ?? 300) - _timeSpent;
    final minutesLeft = timeLeft ~/ 60;
    final secondsLeft = timeLeft % 60;
    final allAnswered = _userAnswers.every((answer) => answer != null);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.test['title'][isKazakh ? 'kazakh' : 'russian'] ?? 'Тест'),
        actions: [
          IconButton(
            icon: const Icon(Icons.timer),
            onPressed: null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Text(
                '${minutesLeft.toString().padLeft(2, '0')}:${secondsLeft.toString().padLeft(2, '0')}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Прогресс бар
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            color: Colors.blue,
            minHeight: 4,
          ),
          
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_currentQuestionIndex + 1}/$totalQuestions',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${(progress * 100).round()}%',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
          
          // Вопрос
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Сұрақ ${_currentQuestionIndex + 1}:',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    currentQuestion['question'][isKazakh ? 'kazakh' : 'russian'] ?? '',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // Варианты ответов
                  ...List.generate(options.length, (index) {
                    final option = options[index];
                    final isSelected = userAnswer == index;
                    final optionText = option['text'][isKazakh ? 'kazakh' : 'russian'] ?? '';
                    
                    return GestureDetector(
  onTap: () => _selectAnswer(index),
  child: Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: isSelected ? Colors.blue[50] : Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: isSelected ? Colors.blue[400]! : Colors.grey[300]!, // Добавлен !
        width: isSelected ? 2 : 1,
      ),
      boxShadow: isSelected ? [
        BoxShadow(
          color: Colors.blue.withOpacity(0.2),
          blurRadius: 4,
          offset: const Offset(0, 2),
        )
      ] : null,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: isSelected ? Colors.blue : Colors.grey[300],
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    String.fromCharCode(65 + index),
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  optionText,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    color: isSelected ? Colors.blue[900] : Colors.black,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  
                  // Индикатор выбранного ответа
                  if (userAnswer != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.check, color: Colors.green),
                            const SizedBox(width: 10),
                            Text(
                              'Жауабыңызды таңдадыңыз: ${String.fromCharCode(65 + userAnswer!)}',
                              style: TextStyle(
                                color: Colors.green[800],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          
          // Кнопки навигации
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: _currentQuestionIndex > 0 ? _previousQuestion : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Артқа'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                  ),
                ),
                
                // Индикатор прогресса по ответам
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_userAnswers.where((a) => a != null).length}/$totalQuestions',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
                
                if (_currentQuestionIndex < totalQuestions - 1)
                  ElevatedButton.icon(
                    onPressed: userAnswer != null ? _nextQuestion : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Келесі'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  )
                else
                  ElevatedButton.icon(
                    onPressed: _submitTest,
                    icon: const Icon(Icons.send),
                    label: const Text('Тестті аяқтау'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      
      // Плавающая кнопка для отправки
      floatingActionButton: _testCompleted ? null : FloatingActionButton.extended(
        onPressed: () {
          // Проверяем, все ли вопросы отвечены
          final unanswered = _userAnswers.where((answer) => answer == null).length;
          if (unanswered > 0) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Сақтандыру'),
                content: Text('$unanswered сұраққа жауап бермегенсіз. Сенімдісіз бе?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Жоқ'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _submitTest();
                    },
                    child: const Text('Иә'),
                  ),
                ],
              ),
            );
          } else {
            _submitTest();
          }
        },
        icon: const Icon(Icons.done_all),
        label: Text(allAnswered ? 'Тестті аяқтау' : '${_userAnswers.where((a) => a != null).length}/$_questions.length'),
        backgroundColor: allAnswered ? Colors.green : Colors.orange,
      ),
    );
  }  
}