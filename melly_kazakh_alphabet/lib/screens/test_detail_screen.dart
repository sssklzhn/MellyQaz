// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/test_provider.dart';
// import '../providers/language_provider.dart';
// import '../services/api_service.dart';
// import 'test_taking_screen.dart';

// class TestDetailScreen extends StatefulWidget {
//   final String testId;

//   const TestDetailScreen({Key? key, required this.testId}) : super(key: key);

//   @override
//   _TestDetailScreenState createState() => _TestDetailScreenState();
// }

// class _TestDetailScreenState extends State<TestDetailScreen> {
//   late Future<Map<String, dynamic>> _testFuture;
//   final ApiService _apiService = ApiService();
//   bool _isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     _testFuture = _fetchTestDetails();
//   }

//   Future<Map<String, dynamic>> _fetchTestDetails() async {
//     try {
//       // Сначала пытаемся получить из провайдера
//       final testProvider = Provider.of<TestProvider>(context, listen: false);
//       final existingTest = testProvider.tests.firstWhere(
//         (t) => t['_id'] == widget.testId,
//         orElse: () => {},
//       );

//       if (existingTest.isNotEmpty) {
//         return existingTest;
//       }

//       // Если нет в провайдере, загружаем через API
//       final test = await _apiService.getTestById(widget.testId);
//       return test;
//     } catch (e) {
//       throw Exception('Не удалось загрузить тест: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final languageProvider = Provider.of<LanguageProvider>(context);
//     final strings = languageProvider.strings;
//     final isKazakh = strings['language'] == 'kazakh';

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(strings['testDetails'] ?? 'Детали теста'),
//       ),
//       body: FutureBuilder<Map<String, dynamic>>(
//         future: _testFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (snapshot.hasError) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(
//                     Icons.error_outline,
//                     size: 64,
//                     color: Colors.red,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     'Ошибка: ${snapshot.error}',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: Colors.red,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: () {
//                       setState(() {
//                         _testFuture = _fetchTestDetails();
//                       });
//                     },
//                     child: const Text('Повторить'),
//                   ),
//                 ],
//               ),
//             );
//           }

//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(
//                     Icons.quiz_outlined,
//                     size: 64,
//                     color: Colors.grey,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     strings['testNotFound'] ?? 'Тест не найден',
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           final test = snapshot.data!;
//           final questions = test['questions'] ?? [];
//           final questionCount = questions.length;
//           final duration = test['duration'] ?? 300;
//           final passingScore = test['passingScore'] ?? 70;

//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Заголовок и описание
//                 Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           test['title'][isKazakh ? 'kazakh' : 'russian'] ?? 'Тест',
//                           style: const TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         if (test['description'] != null)
//                           Text(
//                             test['description'][isKazakh ? 'kazakh' : 'russian'] ?? '',
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: Colors.grey[700],
//                               height: 1.4,
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Статистика теста
//                 Card(
//                   elevation: 2,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       children: [
//                         _buildStatRow(
//                           icon: Icons.format_list_numbered,
//                           label: strings['questions'] ?? 'Вопросы',
//                           value: '$questionCount',
//                         ),
//                         _buildStatRow(
//                           icon: Icons.timer,
//                           label: strings['time'] ?? 'Время',
//                           value: '${duration ~/ 60}:${(duration % 60).toString().padLeft(2, '0')}',
//                         ),
//                         _buildStatRow(
//                           icon: Icons.score,
//                           label: strings['passingScore'] ?? 'Проходной балл',
//                           value: '$passingScore%',
//                         ),
//                         _buildStatRow(
//                           icon: _getDifficultyIcon(test['difficulty'] ?? 'easy'),
//                           label: strings['difficulty'] ?? 'Сложность',
//                           value: _getDifficultyText(test['difficulty'] ?? 'easy', strings),
//                           valueColor: _getDifficultyColor(test['difficulty'] ?? 'easy'),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Правила теста
//                 Card(
//                   elevation: 2,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           strings['testRules'] ?? 'Правила теста:',
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         ..._buildRulesList(strings),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 30),

//                 // Кнопка начала теста
//                 Center(
//                   child: ElevatedButton(
//                     onPressed: _isLoading
//                         ? null
//                         : () => _startTest(context, test),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 40,
//                         vertical: 16,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: _isLoading
//                         ? const SizedBox(
//                             height: 24,
//                             width: 24,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                             ),
//                           )
//                         : Text(
//                             strings['startTest'] ?? 'НАЧАТЬ ТЕСТ',
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Примеры вопросов (первые 2)
//                 if (questionCount > 0)
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         strings['sampleQuestions'] ?? 'Примеры вопросов:',
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       ..._buildSampleQuestions(questions.take(2).toList(), isKazakh),
//                     ],
//                   ),

//                 const SizedBox(height: 40),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildStatRow({
//     required IconData icon,
//     required String label,
//     required String value,
//     Color? valueColor,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         children: [
//           Icon(icon, size: 24, color: Colors.grey[600]),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: valueColor ?? Colors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   IconData _getDifficultyIcon(String difficulty) {
//     switch (difficulty) {
//       case 'easy':
//         return Icons.sentiment_satisfied;
//       case 'medium':
//         return Icons.sentiment_neutral;
//       case 'hard':
//         return Icons.sentiment_dissatisfied;
//       default:
//         return Icons.help;
//     }
//   }

//   Color _getDifficultyColor(String difficulty) {
//     switch (difficulty) {
//       case 'easy':
//         return Colors.green;
//       case 'medium':
//         return Colors.orange;
//       case 'hard':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   String _getDifficultyText(String difficulty, Map<String, String> strings) {
//     switch (difficulty) {
//       case 'easy':
//         return strings['easy'] ?? 'Легкий';
//       case 'medium':
//         return strings['medium'] ?? 'Средний';
//       case 'hard':
//         return strings['hard'] ?? 'Сложный';
//       default:
//         return difficulty;
//     }
//   }

//   List<Widget> _buildRulesList(Map<String, String> strings) {
//     return [
//       _buildRuleItem('• ${strings['testRule1'] ?? 'Тест ограничен по времени'}'),
//       _buildRuleItem('• ${strings['testRule2'] ?? 'Нельзя пропускать вопросы'}'),
//       _buildRuleItem('• ${strings['testRule3'] ?? 'Ответить можно только один раз'}'),
//       _buildRuleItem('• ${strings['testRule4'] ?? 'Минимальный балл для прохождения'}'),
//     ];
//   }

//   Widget _buildRuleItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Text(
//         text,
//         style: const TextStyle(fontSize: 16),
//       ),
//     );
//   }

//   List<Widget> _buildSampleQuestions(List<dynamic> questions, bool isKazakh) {
//     return questions.map((question) {
//       return Card(
//         margin: const EdgeInsets.only(bottom: 12),
//         elevation: 2,
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 '${questions.indexOf(question) + 1}. ${question['question'][isKazakh ? 'kazakh' : 'russian']}',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               if (question['options'] != null)
//                 ...List.generate(
//                   question['options'].length,
//                   (i) => Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 2),
//                     child: Text(
//                       '${String.fromCharCode(65 + i)}. ${question['options'][i]['text'][isKazakh ? 'kazakh' : 'russian']}',
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: i == question['correctAnswer']
//                             ? Colors.green
//                             : Colors.black,
//                         fontWeight: i == question['correctAnswer']
//                             ? FontWeight.bold
//                             : FontWeight.normal,
//                       ),
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       );
//     }).toList();
//   }

//   Future<void> _startTest(BuildContext context, Map<String, dynamic> test) async {
//   setState(() {
//     _isLoading = true;
//   });

//   try {
//     // Проверяем, есть ли вопросы в тесте
//     if (test['questions'] == null || (test['questions'] as List).isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text('Тестте сұрақтар жоқ'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }

//     // Навигация на экран прохождения теста
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => TestTakingScreen(test: test),
//       ),
//     );
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Ошибка: $e'),
//         backgroundColor: Colors.red,
//       ),
//     );
//   } finally {
//     if (mounted) {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//   }
// } 
// test_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/test_provider.dart';
import '../providers/language_provider.dart';
import 'test_taking_screen.dart';

class TestDetailScreen extends StatefulWidget {
  final String testId;

  const TestDetailScreen({Key? key, required this.testId}) : super(key: key);

  @override
  _TestDetailScreenState createState() => _TestDetailScreenState();
}

class _TestDetailScreenState extends State<TestDetailScreen> {
  late Future<Map<String, dynamic>> _testFuture;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _testFuture = _fetchTestDetails();
  }

  Future<Map<String, dynamic>> _fetchTestDetails() async {
    try {
      final testProvider = Provider.of<TestProvider>(context, listen: false);
      await testProvider.fetchTest(widget.testId);
      
      return testProvider.currentTest ?? {};
    } catch (e) {
      print('Тестті жүктеу қатесі: $e');
      
      // Қазақша уақытша тест
      return _getKazakhMockTest();
    }
  }

  // Таза қазақша уақытша тест
  Map<String, dynamic> _getKazakhMockTest() {
    return {
      '_id': widget.testId,
      'title': {
        'kazakh': 'Қазақ әліпбиі',
        'russian': 'Казахский алфавит'
      },
      'description': {
        'kazakh': 'Негізгі әріптер мен дыбыстар',
        'russian': 'Основные буквы и звуки'
      },
      'language': 'kazakh',
      'category': 'alphabet',
      'difficulty': 'easy',
      'duration': 300,
      'totalPoints': 100,
      'passingScore': 60,
      'questions': [
        {
          'question': {
            'kazakh': '«Әже» сөзінің бірінші әрпі қандай?',
            'russian': 'Какая первая буква в слове "Әже"?'
          },
          'options': [
            {'text': {'kazakh': 'Ә', 'russian': 'Ә'}},
            {'text': {'kazakh': 'А', 'russian': 'А'}},
            {'text': {'kazakh': 'Э', 'russian': 'Э'}},
            {'text': {'kazakh': 'Е', 'russian': 'Е'}},
          ],
          'correctAnswer': 0,
          'points': 10,
          'explanation': {
            'kazakh': '«Ә» әрпі қазақ тілінің ерекше әрпі',
            'russian': 'Буква "Ә" - особая казахская буква'
          }
        },
        {
          'question': {
            'kazakh': '«Үй» сөзі қалай айтылады?',
            'russian': 'Как произносится слово "Үй"?'
          },
          'options': [
            {'text': {'kazakh': '[үй]', 'russian': '[үй]'}},
            {'text': {'kazakh': '[уй]', 'russian': '[уй]'}},
            {'text': {'kazakh': '[ой]', 'russian': '[ой]'}},
            {'text': {'kazakh': '[ый]', 'russian': '[ый]'}},
          ],
          'correctAnswer': 0,
          'points': 10,
          'explanation': {
            'kazakh': '«Ү» әрпі «ү» дыбысын береді',
            'russian': 'Буква "Ү" дает звук "ү"'
          }
        },
      ]
    };
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final strings = languageProvider.strings;
    
    // Әрқашан қазақша көрсетеміз
    final isKazakh = true; // Тек қазақша

    return Scaffold(
      appBar: AppBar(
        title: Text(strings['testDetails'] ?? 'Тест туралы'),
        centerTitle: true,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _testFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Тест жүктелуде...',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Қате: ${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.red,
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _testFuture = _fetchTestDetails();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Қайта жүктеу'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.quiz_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Тест табылмады',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          final test = snapshot.data!;
          final questions = test['questions'] ?? [];
          final questionCount = questions.length;
          final duration = test['duration'] ?? 300;
          final passingScore = test['passingScore'] ?? 70;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Тақырып және сипаттама
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          test['title']?['kazakh'] ?? 'Тест',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[800],
                          ),
                        ),
                        SizedBox(height: 10),
                        if (test['description'] != null)
                          Text(
                            test['description']?['kazakh'] ?? '',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                              height: 1.5,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Тест статистикасы
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildStatRow(
                          icon: Icons.format_list_numbered,
                          label: 'Сұрақтар саны',
                          value: '$questionCount',
                        ),
                        _buildStatRow(
                          icon: Icons.timer,
                          label: 'Уақыт шегі',
                          value: '${duration ~/ 60}:${(duration % 60).toString().padLeft(2, '0')}',
                        ),
                        _buildStatRow(
                          icon: Icons.score,
                          label: 'Тапсыратын балл',
                          value: '$passingScore%',
                        ),
                        _buildStatRow(
                          icon: _getDifficultyIcon(test['difficulty'] ?? 'easy'),
                          label: 'Қиындық деңгейі',
                          value: _getKazakhDifficultyText(test['difficulty'] ?? 'easy'),
                          valueColor: _getDifficultyColor(test['difficulty'] ?? 'easy'),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Тест ережелері
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Тест ережелері:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[800],
                          ),
                        ),
                        SizedBox(height: 10),
                        ..._buildKazakhRulesList(),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // Тестті бастау батырмасы
                Center(
                  child: ElevatedButton(
                    onPressed: _isLoading
                        ? null
                        : () => _startTest(context, test),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 4,
                    ),
                    child: _isLoading
                        ? SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            'ТЕСТТІ БАСТАУ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                SizedBox(height: 20),

                // Сұрақ үлгілері (алғашқы 2)
                if (questionCount > 0)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Сұрақ үлгілері:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                      SizedBox(height: 12),
                      ..._buildKazakhSampleQuestions(questions.take(2).toList()),
                    ],
                  ),

                SizedBox(height: 40),

                // Ескертпе
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue[700]),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Бұл қазақ тілін үйренуге арналған тест. Барлық сұрақтар мен жауаптар қазақ тілінде берілген.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blue[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 24, color: Colors.blue[600]),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: valueColor ?? Colors.blue[800],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getDifficultyIcon(String difficulty) {
    switch (difficulty) {
      case 'easy':
        return Icons.sentiment_satisfied_alt;
      case 'medium':
        return Icons.sentiment_neutral;
      case 'hard':
        return Icons.sentiment_dissatisfied;
      default:
        return Icons.help_outline;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'easy':
        return Colors.green;
      case 'medium':
        return Colors.orange;
      case 'hard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getKazakhDifficultyText(String difficulty) {
    switch (difficulty) {
      case 'easy':
        return 'Оңай';
      case 'medium':
        return 'Орташа';
      case 'hard':
        return 'Қиын';
      default:
        return difficulty;
    }
  }

  List<Widget> _buildKazakhRulesList() {
    return [
      _buildRuleItem('• Тест уақытпен шектелген'),
      _buildRuleItem('• Сұрақтарды өткізіп жіберуге болмайды'),
      _buildRuleItem('• Бір реттен көп жауап беруге болмайды'),
      _buildRuleItem('• Тапсыру үшін ең төменгі балл: 70%'),
      _buildRuleItem('• Әрбір дұрыс жауап балл береді'),
    ];
  }

  Widget _buildRuleItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildKazakhSampleQuestions(List<dynamic> questions) {
    return questions.asMap().entries.map((entry) {
      final index = entry.key;
      final question = entry.value;
      
      return Card(
        margin: EdgeInsets.only(bottom: 15),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${index + 1}. ${question['question']?['kazakh'] ?? ''}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue[800],
                ),
              ),
              SizedBox(height: 10),
              if (question['options'] != null)
                ...List.generate(
                  question['options'].length,
                  (i) => Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: i == question['correctAnswer'] ? Colors.green[100] : Colors.grey[100],
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
      color: i == question['correctAnswer'] 
          ? Colors.green 
          : Colors.grey[300]!,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              String.fromCharCode(65 + i),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: i == question['correctAnswer'] ? FontWeight.bold : FontWeight.normal,
                                color: i == question['correctAnswer'] ? Colors.green[800] : Colors.black,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            question['options'][i]['text']?['kazakh'] ?? '',
                            style: TextStyle(
                              fontSize: 14,
                              color: i == question['correctAnswer'] ? Colors.green[800] : Colors.black,
                              fontWeight: i == question['correctAnswer'] ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }).toList();
  }

  Future<void> _startTest(BuildContext context, Map<String, dynamic> test) async {
  setState(() {
    _isLoading = true;
  });

  try {
    // Тестте сұрақтар бар екенін тексереміз
    if (test['questions'] == null || (test['questions'] as List).isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Тестте сұрақтар жоқ'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final testLanguage = test['language'] ?? 'kazakh';
    final currentLanguage = Provider.of<LanguageProvider>(context, listen: false).language;

    // Егер тест тілі мен қолданушы тілі сәйкес келмесе, қате бермейміз
    // Өйткені бұл қазақ тілін орыс тілінде үйрету тесті болуы мүмкін
    // Бірақ хабарлаймыз
    if (testLanguage != currentLanguage) {
      String message = '';
      if (testLanguage == 'kazakh' && currentLanguage == 'russian') {
        message = 'Бұл тест қазақ тілінде. Орыс тіліндегі қазақша тест таңдаңыз.';
      } else if (testLanguage == 'russian' && currentLanguage == 'kazakh') {
        message = 'Бұл тест орыс тілінде. Қазақ тіліндегі тест таңдаңыз.';
      }
      
      if (message.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 3),
          ),
        );
        return;
      }
    }

    // Тестті өту экранына өтеміз
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TestTakingScreen(test: test),
      ),
    );
  } catch (e) {
    print('Тестті бастау қатесі: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Қате: $e'),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
}