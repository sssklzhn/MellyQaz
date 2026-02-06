// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/test_provider.dart';
// import '../providers/language_provider.dart';
// import 'test_detail_screen.dart';

// class TestsScreen extends StatefulWidget {
//   const TestsScreen({Key? key}) : super(key: key);

//   @override
//   _TestsScreenState createState() => _TestsScreenState();
// }

// class _TestsScreenState extends State<TestsScreen> {
//   late Future<void> _loadingFuture;

//   @override
//   void initState() {
//     super.initState();
//     _loadingFuture = _loadTests();
//   }

//   Future<void> _loadTests() async {
//     try {
//       final testProvider = Provider.of<TestProvider>(context, listen: false);
//       final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
      
//       print('🔄 Тесттер жүктелуде... Тіл: ${languageProvider.language}');
      
//       await testProvider.fetchTests(languageProvider.language);
      
//       print('✅ Тесттер жүктелді. Саны: ${testProvider.tests.length}');
      
//     } catch (e) {
//       print('❌ Тесттерді жүктеу қатесі: $e');
//     }
//   }

//   Widget _buildCategoryCard({
//     required BuildContext context,
//     required String title,
//     required String description,
//     required int testCount,
//     required String category,
//     required Color color,
//     required IconData icon,
//   }) {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(15),
//         onTap: () {
//           _navigateToCategoryTests(context, category);
//         },
//         child: Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
//             ),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: color.withOpacity(0.2),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(icon, color: color, size: 30),
//                   ),
//                   const SizedBox(width: 15),
//                   Expanded(
//                     child: Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 15),
//               Text(
//                 description,
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey[700],
//                   height: 1.5,
//                 ),
//               ),
//               const SizedBox(height: 15),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: color.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       '$testCount тест',
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: color,
//                       ),
//                     ),
//                   ),
//                   Icon(
//                     Icons.arrow_forward_ios,
//                     size: 16,
//                     color: color,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _navigateToCategoryTests(BuildContext context, String category) {
//     final testProvider = Provider.of<TestProvider>(context, listen: false);
//     final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    
//     // Тек ағымдағы тілдегі және категориядағы тесттер
//     final categoryTests = testProvider.tests
//         .where((test) => 
//             (test['category'] ?? '') == category && 
//             (test['language'] ?? '') == languageProvider.language)
//         .toList();

//     if (categoryTests.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('$category санатында тесттер табылмады'),
//           backgroundColor: Colors.orange,
//         ),
//       );
//       return;
//     }

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) => Container(
//         padding: const EdgeInsets.all(20),
//         height: MediaQuery.of(context).size.height * 0.8,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   _getCategoryTitle(category, languageProvider.language),
//                   style: const TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Icons.close),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Text(
//               '${categoryTests.length} тест табылды',
//               style: TextStyle(color: Colors.grey[600]),
//             ),
//             const SizedBox(height: 20),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: categoryTests.length,
//                 itemBuilder: (context, index) {
//                   final test = categoryTests[index];
//                   return _buildTestItem(context, test, index);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTestItem(BuildContext context, dynamic test, int index) {
//     final difficulty = test['difficulty'] ?? 'easy';
//     final color = _getDifficultyColor(difficulty);
//     final difficultyText = _getDifficultyText(difficulty);
//     final duration = test['duration'] ?? 300;
//     final minutes = duration ~/ 60;
//     final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
//     final isKazakh = languageProvider.language == 'kazakh';

//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: ListTile(
//         contentPadding: const EdgeInsets.all(16),
//         leading: Container(
//           width: 50,
//           height: 50,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Center(
//             child: Text(
//               '${index + 1}',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//           ),
//         ),
//         title: Text(
//           isKazakh 
//               ? (test['title']?['kazakh']?.toString() ?? 'Тест')
//               : (test['title']?['russian']?.toString() ?? 'Тест'),
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 5),
//             Text(
//               isKazakh
//                   ? (test['description']?['kazakh']?.toString() ?? '')
//                   : (test['description']?['russian']?.toString() ?? ''),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.grey[600],
//               ),
//             ),
//             const SizedBox(height: 8),
//             Wrap(
//               spacing: 8,
//               children: [
//                 Chip(
//                   label: Text(difficultyText),
//                   backgroundColor: color.withOpacity(0.1),
//                   labelStyle: TextStyle(
//                     color: color,
//                     fontSize: 11,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                 ),
//                 Chip(
//                   label: Text('$minutes мин'),
//                   backgroundColor: Colors.grey[100],
//                   labelStyle: const TextStyle(fontSize: 11),
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//         onTap: () {
//           Navigator.pop(context);
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => TestDetailScreen(testId: test['_id']),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   String _getCategoryTitle(String category, String language) {
//     if (language == 'kazakh') {
//       switch (category) {
//         case 'alphabet':
//           return 'Әліпби тесттері';
//         case 'vocabulary':
//           return 'Сөздік тесттері';
//         case 'grammar':
//           return 'Грамматика тесттері';
//         default:
//           return 'Тесттер';
//       }
//     } else {
//       switch (category) {
//         case 'alphabet':
//           return 'Тесты по алфавиту';
//         case 'vocabulary':
//           return 'Тесты по словарю';
//         case 'grammar':
//           return 'Тесты по грамматике';
//         default:
//           return 'Тесты';
//       }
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

//   String _getDifficultyText(String difficulty) {
//     final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    
//     if (languageProvider.language == 'kazakh') {
//       switch (difficulty) {
//         case 'easy':
//           return 'Оңай';
//         case 'medium':
//           return 'Орташа';
//         case 'hard':
//           return 'Қиын';
//         default:
//           return difficulty;
//       }
//     } else {
//       switch (difficulty) {
//         case 'easy':
//           return 'Легкий';
//         case 'medium':
//           return 'Средний';
//         case 'hard':
//           return 'Сложный';
//         default:
//           return difficulty;
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final testProvider = Provider.of<TestProvider>(context);
//     final languageProvider = Provider.of<LanguageProvider>(context);
//     final isKazakh = languageProvider.language == 'kazakh';

//     // Тек ағымдағы тілдегі тесттерді аламыз
//     final currentLanguageTests = testProvider.tests
//         .where((test) => (test['language'] ?? '') == languageProvider.language)
//         .toList();

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           isKazakh ? 'Қазақ тілі тесттері' : 'Тесты казахского языка',
//           style: const TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: () {
//               _loadTests();
//             },
//           ),
//         ],
//       ),
//       body: FutureBuilder(
//         future: _loadingFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(
//                       isKazakh ? Colors.blue : Colors.red,
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   Text(
//                     isKazakh ? 'Тесттер жүктелуде...' : 'Тесты загружаются...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           if (currentLanguageTests.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.quiz_outlined,
//                     size: 80,
//                     color: Colors.grey[400],
//                   ),
//                   SizedBox(height: 20),
//                   Text(
//                     isKazakh ? 'Тесттер табылмады' : 'Тесты не найдены',
//                     style: TextStyle(
//                       fontSize: 18,
//                       color: Colors.grey,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     isKazakh 
//                         ? 'Қайта жүктеу үшін төмендегі батырманы басыңыз'
//                         : 'Нажмите кнопку ниже для перезагрузки',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   ElevatedButton.icon(
//                     onPressed: _loadTests,
//                     icon: const Icon(Icons.refresh),
//                     label: Text(isKazakh ? 'Қайта жүктеу' : 'Перезагрузить'),
//                   ),
//                 ],
//               ),
//             );
//           }

//           // Группируем тесты по категориям
//           final alphabetTests = currentLanguageTests
//               .where((test) => (test['category'] ?? '') == 'alphabet')
//               .length;
//           final vocabularyTests = currentLanguageTests
//               .where((test) => (test['category'] ?? '') == 'vocabulary')
//               .length;
//           final grammarTests = currentLanguageTests
//               .where((test) => (test['category'] ?? '') == 'grammar')
//               .length;

//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   isKazakh ? 'Қош келдіңіз!' : 'Добро пожаловать!',
//                   style: const TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: 5),
//                 Text(
//                   isKazakh
//                       ? 'Қазақ тілін үйрену үшін тесттер таңдаңыз'
//                       : 'Выберите тесты для изучения казахского языка',
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.grey[600],
//                   ),
//                 ),
//                 SizedBox(height: 30),

//                 _buildCategoryCard(
//                   context: context,
//                   title: isKazakh ? 'Әліпби' : 'Алфавит',
//                   description: isKazakh
//                       ? 'Қазақ әліпбиінің арнайы әріптерін үйреніңіз'
//                       : 'Изучите особые буквы казахского алфавита',
//                   testCount: alphabetTests,
//                   category: 'alphabet',
//                   color: isKazakh ? Colors.blue : Colors.red,
//                   icon: Icons.abc,
//                 ),

//                 SizedBox(height: 20),

//                 _buildCategoryCard(
//                   context: context,
//                   title: isKazakh ? 'Сөздік' : 'Словарь',
//                   description: isKazakh
//                       ? 'Күнделікті қазақша сөздер мен олардың мағыналары'
//                       : 'Повседневные казахские слова и их значения',
//                   testCount: vocabularyTests,
//                   category: 'vocabulary',
//                   color: isKazakh ? Colors.purple : Colors.deepOrange,
//                   icon: Icons.library_books,
//                 ),

//                 SizedBox(height: 20),

//                 _buildCategoryCard(
//                   context: context,
//                   title: isKazakh ? 'Грамматика' : 'Грамматика',
//                   description: isKazakh
//                       ? 'Қазақ тілінің грамматикалық ережелерін үйреніңіз'
//                       : 'Изучите грамматические правила казахского языка',
//                   testCount: grammarTests,
//                   category: 'grammar',
//                   color: isKazakh ? Colors.teal : Colors.green,
//                   icon: Icons.grade,
//                 ),

//                 SizedBox(height: 30),

//                 // Статистика
//                 Card(
//                   elevation: 2,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           isKazakh ? 'Статистика' : 'Статистика',
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 15),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             _buildStatItem(
//                               value: '${currentLanguageTests.length}',
//                               label: isKazakh ? 'Барлық тест' : 'Все тесты',
//                               color: isKazakh ? Colors.blue : Colors.red,
//                             ),
//                             _buildStatItem(
//                               value: alphabetTests.toString(),
//                               label: isKazakh ? 'Әліпби' : 'Алфавит',
//                               color: isKazakh ? Colors.blue : Colors.red,
//                             ),
//                             _buildStatItem(
//                               value: vocabularyTests.toString(),
//                               label: isKazakh ? 'Сөздік' : 'Словарь',
//                               color: isKazakh ? Colors.purple : Colors.deepOrange,
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 20),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildStatItem({
//     required String value,
//     required String label,
//     required Color color,
//   }) {
//     return Column(
//       children: [
//         Container(
//           width: 60,
//           height: 60,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             shape: BoxShape.circle,
//           ),
//           child: Center(
//             child: Text(
//               value,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//           ),
//         ),
//         SizedBox(height: 8),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 12,
//             color: Colors.grey[600],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/test_provider.dart';
import '../providers/language_provider.dart';
import 'test_detail_screen.dart';

class TestsScreen extends StatefulWidget {
  const TestsScreen({Key? key}) : super(key: key);

  @override
  _TestsScreenState createState() => _TestsScreenState();
}

class _TestsScreenState extends State<TestsScreen> {
  late Future<void> _loadingFuture;

  @override
  void initState() {
    super.initState();
    _loadingFuture = _loadTests();
  }

  Future<void> _loadTests() async {
    print('🎯 ============ _loadTests() басталды ============');
    try {
      final testProvider = Provider.of<TestProvider>(context, listen: false);
      final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
      
      print('🎯 Тіл: ${languageProvider.language}');
      print('🎯 API URL: http://localhost:5000/api/tests/${languageProvider.language}');
      
      await testProvider.fetchTests(languageProvider.language);
      
      print('✅ Тесттер жүктелді. Саны: ${testProvider.tests.length}');
      
      // Деректерді тексеру
      if (testProvider.tests.isNotEmpty) {
        print('📋 Деректерді тексеру:');
        for (var i = 0; i < testProvider.tests.length && i < 3; i++) {
          final test = testProvider.tests[i];
          print('  Тест #${i + 1}:');
          print('    ID: ${test['_id']}');
          print('    Тілі: ${test['language']}');
          print('    Категория: ${test['category']}');
          print('    Атауы (қазақша): ${test['title']?['kazakh']}');
          print('    Атауы (орысша): ${test['title']?['russian']}');
        }
      }
      
    } catch (e) {
      print('❌ Тесттерді жүктеу қатесі: $e');
    }
    print('🏁 ============ _loadTests() аяқталды ============');
  }

  Widget _buildCategoryCard({
    required BuildContext context,
    required String title,
    required String description,
    required int testCount,
    required String category,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          _navigateToCategoryTests(context, category);
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 30),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$testCount тест',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: color,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToCategoryTests(BuildContext context, String category) {
    final testProvider = Provider.of<TestProvider>(context, listen: false);
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    
    final categoryTests = testProvider.tests
        .where((test) => 
            (test['category'] ?? '') == category && 
            (test['language'] ?? '') == languageProvider.language)
        .toList();

    if (categoryTests.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$category санатында тесттер табылмады'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _getCategoryTitle(category, languageProvider.language),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '${categoryTests.length} тест табылды',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: categoryTests.length,
                itemBuilder: (context, index) {
                  final test = categoryTests[index];
                  return _buildTestItem(context, test, index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestItem(BuildContext context, dynamic test, int index) {
    final difficulty = test['difficulty'] ?? 'easy';
    final color = _getDifficultyColor(difficulty);
    final difficultyText = _getDifficultyText(difficulty);
    final duration = test['duration'] ?? 300;
    final minutes = duration ~/ 60;
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    final isKazakh = languageProvider.language == 'kazakh';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              '${index + 1}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        title: Text(
          isKazakh 
              ? (test['title']?['kazakh']?.toString() ?? 'Тест')
              : (test['title']?['russian']?.toString() ?? 'Тест'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),
            Text(
              isKazakh
                  ? (test['description']?['kazakh']?.toString() ?? '')
                  : (test['description']?['russian']?.toString() ?? ''),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                Chip(
                  label: Text(difficultyText),
                  backgroundColor: color.withOpacity(0.1),
                  labelStyle: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                Chip(
                  label: Text('$minutes мин'),
                  backgroundColor: Colors.grey[100],
                  labelStyle: const TextStyle(fontSize: 11),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TestDetailScreen(testId: test['_id']),
            ),
          );
        },
      ),
    );
  }

  String _getCategoryTitle(String category, String language) {
    if (language == 'kazakh') {
      switch (category) {
        case 'alphabet':
          return 'Әліпби тесттері';
        case 'vocabulary':
          return 'Сөздік тесттері';
        case 'grammar':
          return 'Грамматика тесттері';
        default:
          return 'Тесттер';
      }
    } else {
      switch (category) {
        case 'alphabet':
          return 'Тесты по алфавиту';
        case 'vocabulary':
          return 'Тесты по словарю';
        case 'grammar':
          return 'Тесты по грамматике';
        default:
          return 'Тесты';
      }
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

  String _getDifficultyText(String difficulty) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    
    if (languageProvider.language == 'kazakh') {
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
    } else {
      switch (difficulty) {
        case 'easy':
          return 'Легкий';
        case 'medium':
          return 'Средний';
        case 'hard':
          return 'Сложный';
        default:
          return difficulty;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final testProvider = Provider.of<TestProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isKazakh = languageProvider.language == 'kazakh';

    print('🎯 ============ build() басталды ============');
    print('🎯 Қолданушы тілі: ${languageProvider.language}');
    print('🎯 Барлық тесттер: ${testProvider.tests.length}');

    // МАҢЫЗДЫ: Тек ағымдағы тілдегі тесттерді аламыз
    final currentLanguageTests = testProvider.tests
        .where((test) {
          final testLanguage = test['language'] ?? '';
          final userLanguage = languageProvider.language;
          print('  Тестті тексеру: ${test['_id']} - тілі: $testLanguage, қолданушы тілі: $userLanguage');
          return testLanguage == userLanguage;
        })
        .toList();

    print('🎯 Сүзгіленген тесттер: ${currentLanguageTests.length}');
    
    // Егер сүзгіленген тесттер жоқ болса, бірақ барлық тесттер бар болса
    if (currentLanguageTests.isEmpty && testProvider.tests.isNotEmpty) {
      print('⚠️ ЕСКЕРТПЕ: Сүзгіленген тесттер жоқ, бірақ барлық тесттер: ${testProvider.tests.length}');
      print('⚠️ Себебі: Тесттердің language өрісі бос немесе сәйкес емес');
      for (var test in testProvider.tests) {
        print('    Тест ID: ${test['_id']}, Тілі: ${test['language']}');
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isKazakh ? 'Қазақ тілі тесттері' : 'Тесты казахского языка',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _loadTests();
            },
          ),
        ],
      ),
      body: FutureBuilder(
        future: _loadingFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isKazakh ? Colors.blue : Colors.red,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    isKazakh ? 'Тесттер жүктелуде...' : 'Тесты загружаются...',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }

          if (currentLanguageTests.isEmpty) {
            print('🎯 Экран: Тесттер табылмады');
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.quiz_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: 20),
                  Text(
                    isKazakh ? 'Тесттер табылмады' : 'Тесты не найдены',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    isKazakh 
                        ? 'Қайта жүктеу үшін төмендегі батырманы басыңыз'
                        : 'Нажмите кнопку ниже для перезагрузки',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _loadTests,
                    icon: const Icon(Icons.refresh),
                    label: Text(isKazakh ? 'Қайта жүктеу' : 'Перезагрузить'),
                  ),
                ],
              ),
            );
          }

          print('🎯 Экран: ${currentLanguageTests.length} тест көрсетілуде');
          print('🎯 Бірінші тест атауы (қазақша): ${currentLanguageTests[0]['title']?['kazakh']}');
          print('🎯 Бірінші тест атауы (орысша): ${currentLanguageTests[0]['title']?['russian']}');

          final alphabetTests = currentLanguageTests
              .where((test) => (test['category'] ?? '') == 'alphabet')
              .length;
          final vocabularyTests = currentLanguageTests
              .where((test) => (test['category'] ?? '') == 'vocabulary')
              .length;
          final grammarTests = currentLanguageTests
              .where((test) => (test['category'] ?? '') == 'grammar')
              .length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isKazakh ? 'Қош келдіңіз!' : 'Добро пожаловать!',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  isKazakh
                      ? 'Қазақ тілін үйрену үшін тесттер таңдаңыз'
                      : 'Выберите тесты для изучения казахского языка',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 30),

                _buildCategoryCard(
                  context: context,
                  title: isKazakh ? 'Әліпби' : 'Алфавит',
                  description: isKazakh
                      ? 'Қазақ әліпбиінің арнайы әріптерін үйреніңіз'
                      : 'Изучите особые буквы казахского алфавита',
                  testCount: alphabetTests,
                  category: 'alphabet',
                  color: isKazakh ? Colors.blue : Colors.red,
                  icon: Icons.abc,
                ),

                SizedBox(height: 20),

                _buildCategoryCard(
                  context: context,
                  title: isKazakh ? 'Сөздік' : 'Словарь',
                  description: isKazakh
                      ? 'Күнделікті қазақша сөздер мен олардың мағыналары'
                      : 'Повседневные казахские слова и их значения',
                  testCount: vocabularyTests,
                  category: 'vocabulary',
                  color: isKazakh ? Colors.purple : Colors.deepOrange,
                  icon: Icons.library_books,
                ),

                SizedBox(height: 20),

                _buildCategoryCard(
                  context: context,
                  title: isKazakh ? 'Грамматика' : 'Грамматика',
                  description: isKazakh
                      ? 'Қазақ тілінің грамматикалық ережелерін үйреніңіз'
                      : 'Изучите грамматические правила казахского языка',
                  testCount: grammarTests,
                  category: 'grammar',
                  color: isKazakh ? Colors.teal : Colors.green,
                  icon: Icons.grade,
                ),

                SizedBox(height: 30),

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isKazakh ? 'Статистика' : 'Статистика',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatItem(
                              value: '${currentLanguageTests.length}',
                              label: isKazakh ? 'Барлық тест' : 'Все тесты',
                              color: isKazakh ? Colors.blue : Colors.red,
                            ),
                            _buildStatItem(
                              value: alphabetTests.toString(),
                              label: isKazakh ? 'Әліпби' : 'Алфавит',
                              color: isKazakh ? Colors.blue : Colors.red,
                            ),
                            _buildStatItem(
                              value: vocabularyTests.toString(),
                              label: isKazakh ? 'Сөздік' : 'Словарь',
                              color: isKazakh ? Colors.purple : Colors.deepOrange,
                            ),
                          ],
                        ),
                      ],
                    ),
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

  Widget _buildStatItem({
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
