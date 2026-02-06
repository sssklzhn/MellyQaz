
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'dart:io';
// import 'dart:async';

// class TestProvider with ChangeNotifier {
//   // ==================== КОНСТАНТАЛАР ====================
//   static const String _baseUrl = 'http://localhost:5000';
//   static const bool _debugMode = true;
  
//   // ==================== ДЕРЕКТЕР ====================
//   List<dynamic> _tests = [];
//   bool _isLoading = false;
//   Map<String, dynamic>? _currentTest;
//   Map<String, dynamic>? _testStats;
  
//   // ==================== GETTERS ====================
//   List<dynamic> get tests => _tests;
//   bool get isLoading => _isLoading;
//   Map<String, dynamic>? get currentTest => _currentTest;
//   Map<String, dynamic>? get testStats => _testStats;
  
//   // ==================== ЖУРНАЛДАУ ====================
//   void _log(String message, {String type = 'INFO'}) {
//     if (_debugMode) {
//       final timestamp = DateTime.now().toString().split('.').first;
//       print('[$timestamp] [$type] $message');
//     }
//   }
  
//   // ==================== API БАЙЛАНЫСЫН ТЕКСЕРУ ====================
//   Future<bool> testApiConnection() async {
//     _log('API байланысын тексеру басталды', type: '🔗');
    
//     try {
//       // 1. Негізгі сервер тексеру
//       _log('GET $_baseUrl/', type: '🌐');
//       final healthResponse = await http.get(
//         Uri.parse('$_baseUrl/'),
//         headers: {'Accept': 'application/json'},
//       ).timeout(Duration(seconds: 5));
      
//       _log('Статус: ${healthResponse.statusCode}', type: '📡');
      
//       if (healthResponse.statusCode != 200) {
//         _log('Сервер жауап бермейді', type: '❌');
//         return false;
//       }
      
//       return true;
//     } catch (error) {
//       _log('Байланыс қатесі: $error', type: '❌');
//       _log('Қате түрі: ${error.runtimeType}', type: '🔧');
      
//       if (error is SocketException) {
//         _log('Сокет қатесі - сервер істемеген', type: '🔌');
//       } else if (error is TimeoutException) {
//         _log('Уақыт аяқталды - серверге қосылу мүмкін емес', type: '⏰');
//       } else if (error is http.ClientException) {
//         _log('Клиент қатесі - желі мәселесі', type: '📶');
//       }
      
//       return false;
//     }
//   }
  
//   // ==================== ТЕСТТЕРДІ ЖҮКТЕУ ====================
//   Future<void> fetchTests(String language) async {
//     _log('fetchTests басталды: language=$language', type: '🔄');
    
//     // Build кезінде notifyListeners() шақырмау
//     Future.delayed(Duration.zero, () {
//       _isLoading = true;
//       notifyListeners();
//     });
    
//     try {
//       final url = '$_baseUrl/api/tests/$language';
//       _log('GET $url', type: '🌐');
      
//       final response = await http.get(
//         Uri.parse(url),
//         headers: {
//           'Accept': 'application/json',
//           'Content-Type': 'application/json',
//         },
//       ).timeout(Duration(seconds: 15));
      
//       _log('Статус код: ${response.statusCode}', type: '📡');
      
//       if (response.statusCode == 200) {
//         try {
//           final data = json.decode(response.body);
//           _log('JSON декодталды', type: '✅');
//           _log('Деректер: success=${data['success']}', type: '📈');
          
//           if (data['success'] == true && data['tests'] != null) {
//             _tests = List<dynamic>.from(data['tests']);
            
//             // Егер тесттерде language өрісі жоқ болса, қосу
//             for (var i = 0; i < _tests.length; i++) {
//               if (_tests[i]['language'] == null) {
//                 _tests[i]['language'] = language;
//               }
//             }
            
//             _log('Тесттер сақталды: ${_tests.length}', type: '✅');
//           } else {
//             _log('Тесттер жоқ немесе қате формат', type: '⚠️');
//             _tests = [];
//           }
//         } catch (e) {
//           _log('JSON декодтау қатесі: $e', type: '❌');
//           _tests = [];
//         }
//       } else {
//         _log('Сервер қатесі: ${response.statusCode}', type: '❌');
//         _tests = [];
//       }
//     } catch (error) {
//       _log('Жүктеу қатесі: $error', type: '❌');
//       _log('Қате түрі: ${error.runtimeType}', type: '🔧');
//       _tests = [];
//     } finally {
//       // Build кезінде notifyListeners() шақырмау
//       Future.delayed(Duration.zero, () {
//         _isLoading = false;
//         notifyListeners();
//       });
//       _log('fetchTests аяқталды', type: '🏁');
//     }
//   }
  
//   // ==================== ЖЕКЕ ТЕСТ ЖҮКТЕУ ====================
//   Future<void> fetchTest(String testId) async {
//     _log('fetchTest басталды: testId=$testId', type: '🔄');
    
//     Future.delayed(Duration.zero, () {
//       _isLoading = true;
//       notifyListeners();
//     });
    
//     try {
//       final url = '$_baseUrl/api/tests/test/$testId';
//       _log('GET $url', type: '🌐');
      
//       final response = await http.get(
//         Uri.parse(url),
//         headers: {
//           'Accept': 'application/json',
//           'Content-Type': 'application/json',
//         },
//       ).timeout(Duration(seconds: 15));
      
//       _log('Статус код: ${response.statusCode}', type: '📡');
      
//       if (response.statusCode == 200) {
//         try {
//           final data = json.decode(response.body);
          
//           if (data['success'] == true && data['test'] != null) {
//             _currentTest = data['test'];
//             _log('Тест жүктелді', type: '✅');
//           } else {
//             _log('Тест жоқ немесе қате формат', type: '⚠️');
//             _currentTest = null;
//           }
//         } catch (e) {
//           _log('JSON декодтау қатесі: $e', type: '❌');
//           _currentTest = null;
//         }
//       } else {
//         _log('Сервер қатесі: ${response.statusCode}', type: '❌');
//         _currentTest = null;
//       }
//     } catch (error) {
//       _log('Жүктеу қатесі: $error', type: '❌');
//       _currentTest = null;
//     } finally {
//       Future.delayed(Duration.zero, () {
//         _isLoading = false;
//         notifyListeners();
//       });
//       _log('fetchTest аяқталды', type: '🏁');
//     }
//   }
  
//   // ==================== ҚАЛҒАН ФУНКЦИЯЛАР ====================
//   Future<void> fetchTestStats(String userId) async {
//     try {
//       final response = await http.get(
//         Uri.parse('$_baseUrl/api/tests/stats/$userId'),
//       );
      
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         _testStats = data;
//       }
//     } catch (error) {
//       print('Статистика жүктеу қатесі: $error');
//     }
//   }
  
//   Future<Map<String, dynamic>> submitTest(
//     String testId, 
//     String userId, 
//     List<int> answers, 
//     int timeSpent
//   ) async {
//     try {
//       final response = await http.post(
//         Uri.parse('$_baseUrl/api/tests/submit/$testId'),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode({
//           'userId': userId,
//           'answers': answers,
//           'timeSpent': timeSpent,
//         }),
//       );
      
//       if (response.statusCode == 200) {
//         return json.decode(response.body);
//       }
//       return {'success': false, 'message': 'Сервер қатесі'};
//     } catch (error) {
//       return {'success': false, 'message': error.toString()};
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'dart:async';

class TestProvider with ChangeNotifier {
  // ==================== КОНСТАНТАЛАР ====================
  static const String _baseUrl = 'http://localhost:5000';
  static const bool _debugMode = true;
  
  // ==================== ДЕРЕКТЕР ====================
  List<dynamic> _tests = [];
  bool _isLoading = false;
  Map<String, dynamic>? _currentTest;
  Map<String, dynamic>? _testStats;
  
  // ==================== GETTERS ====================
  List<dynamic> get tests => _tests;
  bool get isLoading => _isLoading;
  Map<String, dynamic>? get currentTest => _currentTest;
  Map<String, dynamic>? get testStats => _testStats;
  
  // ==================== ЖУРНАЛДАУ ====================
  void _log(String message, {String type = 'INFO'}) {
    if (_debugMode) {
      final timestamp = DateTime.now().toString().split('.').first;
      print('[$timestamp] [$type] $message');
    }
  }
  
  // ==================== API БАЙЛАНЫСЫН ТЕКСЕРУ ====================
  Future<bool> testApiConnection() async {
    _log('API байланысын тексеру басталды', type: '🔗');
    
    try {
      final healthResponse = await http.get(
        Uri.parse('$_baseUrl/'),
        headers: {'Accept': 'application/json'},
      ).timeout(Duration(seconds: 5));
      
      _log('Статус: ${healthResponse.statusCode}', type: '📡');
      return healthResponse.statusCode == 200;
    } catch (error) {
      _log('Байланыс қатесі: $error', type: '❌');
      return false;
    }
  }
  
  // ==================== ТЕСТТЕРДІ ЖҮКТЕУ ====================
  Future<void> fetchTests(String language) async {
    _log('fetchTests басталды: language=$language', type: '🔄');
    
    Future.delayed(Duration.zero, () {
      _isLoading = true;
      notifyListeners();
    });
    
    try {
      final url = '$_baseUrl/api/tests/$language';
      _log('GET $url', type: '🌐');
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(Duration(seconds: 15));
      
      _log('Статус код: ${response.statusCode}', type: '📡');
      _log('Жауап ұзындығы: ${response.body.length}', type: '📊');
      
      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          _log('JSON декодталды: success=${data['success']}', type: '✅');
          
          if (data['success'] == true && data['tests'] != null) {
            // ӘР ТЕСТКЕ LANGUAGE ӨРІСІН ҚОСАМЫЗ
            _tests = List<dynamic>.from(data['tests']).map((test) {
              return {
                ...test,
                'language': language, // МАҢЫЗДЫ! Бұл жерде тілді қосамыз
              };
            }).toList();
            
            _log('Тесттер сақталды: ${_tests.length}', type: '✅');
            
            // Деректерді тексеру
            _log('ТЕСТТЕРДІ ТЕКСЕРУ:', type: '🔍');
            for (var i = 0; i < _tests.length; i++) {
              final test = _tests[i];
              _log('Тест #${i + 1}:', type: '📝');
              _log('  ID: ${test['_id']}', type: '📝');
              _log('  Атауы (қазақша): ${test['title']?['kazakh']}', type: '📝');
              _log('  Атауы (орысша): ${test['title']?['russian']}', type: '📝');
              _log('  Тілі: ${test['language']}', type: '📝');
              _log('  Категория: ${test['category']}', type: '📝');
            }
          } else {
            _log('Тесттер жоқ немесе қате формат', type: '⚠️');
            _tests = [];
          }
        } catch (e) {
          _log('JSON декодтау қатесі: $e', type: '❌');
          _tests = [];
        }
      } else {
        _log('Сервер қатесі: ${response.statusCode}', type: '❌');
        _log('Жауап: ${response.body}', type: '📄');
        _tests = [];
      }
    } catch (error) {
      _log('Жүктеу қатесі: $error', type: '❌');
      _tests = [];
    } finally {
      Future.delayed(Duration.zero, () {
        _isLoading = false;
        notifyListeners();
      });
      _log('fetchTests аяқталды', type: '🏁');
    }
  }
  
  // ==================== ЖЕКЕ ТЕСТ ЖҮКТЕУ ====================
  Future<void> fetchTest(String testId) async {
    _log('fetchTest басталды: testId=$testId', type: '🔄');
    
    Future.delayed(Duration.zero, () {
      _isLoading = true;
      notifyListeners();
    });
    
    try {
      final url = '$_baseUrl/api/tests/test/$testId';
      _log('GET $url', type: '🌐');
      
      final response = await http.get(
        Uri.parse(url),
        headers: {'Accept': 'application/json'},
      ).timeout(Duration(seconds: 15));
      
      _log('Статус код: ${response.statusCode}', type: '📡');
      
      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          _log('JSON декодталды: success=${data['success']}', type: '✅');
          
          if (data['success'] == true && data['test'] != null) {
            _currentTest = data['test'];
            _log('Тест жүктелді', type: '✅');
            _log('Тест атауы: ${_currentTest!['title']}', type: '📝');
            _log('Сұрақтар саны: ${(_currentTest!['questions'] ?? []).length}', type: '📊');
          } else {
            _log('Тест жоқ немесе қате формат', type: '⚠️');
            _currentTest = null;
          }
        } catch (e) {
          _log('JSON декодтау қатесі: $e', type: '❌');
          _currentTest = null;
        }
      } else {
        _log('Сервер қатесі: ${response.statusCode}', type: '❌');
        _currentTest = null;
      }
    } catch (error) {
      _log('Жүктеу қатесі: $error', type: '❌');
      _currentTest = null;
    } finally {
      Future.delayed(Duration.zero, () {
        _isLoading = false;
        notifyListeners();
      });
      _log('fetchTest аяқталды', type: '🏁');
    }
  }
  
  // ==================== СТАТИСТИКА ЖҮКТЕУ ====================
  Future<void> fetchTestStats(String userId) async {
    _log('fetchTestStats басталды: userId=$userId', type: '🔄');
    
    try {
      final url = '$_baseUrl/api/tests/stats/$userId';
      _log('GET $url', type: '🌐');
      
      final response = await http.get(
        Uri.parse(url),
      ).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _testStats = data;
        _log('Статистика жүктелді', type: '✅');
      } else {
        _log('Статистика жүктелмеді: ${response.statusCode}', type: '❌');
      }
    } catch (error) {
      _log('Статистика жүктеу қатесі: $error', type: '❌');
    }
  }
  
  // ==================== ТЕСТ НӘТИЖЕЛЕРІН ЖІБЕРУ ====================
  Future<Map<String, dynamic>> submitTest(
    String testId, 
    String userId, 
    List<int> answers, 
    int timeSpent
  ) async {
    _log('submitTest басталды: testId=$testId, userId=$userId', type: '🔄');
    _log('Жауаптар: $answers, Уақыт: $timeSpent секунд', type: '📊');
    
    try {
      final url = '$_baseUrl/api/tests/submit/$testId';
      _log('POST $url', type: '🌐');
      
      final body = json.encode({
        'userId': userId,
        'answers': answers,
        'timeSpent': timeSpent,
      });
      
      _log('Боди мәліметтері: ${body.length} символ', type: '📄');
      
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: body,
      ).timeout(Duration(seconds: 15));
      
      _log('Статус код: ${response.statusCode}', type: '📡');
      _log('Жауап: ${response.body}', type: '📄');
      
      if (response.statusCode == 200) {
        final result = json.decode(response.body);
        _log('Нәтиже жіберілді: success=${result['success']}', type: '✅');
        return result;
      }
      
      _log('Сервер қатесі', type: '❌');
      return {'success': false, 'message': 'Сервер қатесі: ${response.statusCode}'};
    } catch (error) {
      _log('Жіберу қатесі: $error', type: '❌');
      return {'success': false, 'message': error.toString()};
    }
  }
  
  // ==================== БАРЛЫҚ ТЕСТТЕРДІ ЖҮКТЕУ ====================
  Future<void> loadAllTests() async {
    _log('loadAllTests басталды', type: '🔄');
    
    Future.delayed(Duration.zero, () {
      _isLoading = true;
      notifyListeners();
    });
    
    try {
      // API байланысын тексеру
      final isConnected = await testApiConnection();
      if (!isConnected) {
        _log('API қосылымы жоқ', type: '⚠️');
        _tests = [];
        return;
      }
      
      // Екі тілдегі тесттерді де жүктейміз
      await fetchTests('kazakh');
      await fetchTests('russian');
      
      _log('Барлық тесттер жүктелді: ${_tests.length}', type: '✅');
      
      // Статистика
      final kazakhTests = _tests.where((t) => t['language'] == 'kazakh').length;
      final russianTests = _tests.where((t) => t['language'] == 'russian').length;
      
      _log('Статистика:', type: '📊');
      _log('- Қазақша тесттер: $kazakhTests', type: '📊');
      _log('- Орысша тесттер: $russianTests', type: '📊');
      
    } catch (error) {
      _log('loadAllTests қатесі: $error', type: '❌');
      _tests = [];
    } finally {
      Future.delayed(Duration.zero, () {
        _isLoading = false;
        notifyListeners();
      });
      _log('loadAllTests аяқталды', type: '🏁');
    }
  }
  
  // ==================== ДЕРЕКТЕРДІ ТАЗАЛАУ ====================
  void clearCurrentTest() {
    _log('Ағымдағы тест тазаланады', type: '🧹');
    _currentTest = null;
    notifyListeners();
  }
  
  void clearTests() {
    _log('Барлық тесттер тазаланады', type: '🧹');
    _tests = [];
    notifyListeners();
  }
  
  // ==================== УАҚЫТША ТЕСТТЕР (fallback) ====================
  void addMockTests(String language) {
    _log('Уақытша тесттер қосылады: $language', type: '➕');
    
    if (language == 'kazakh') {
      _tests = [
        {
          '_id': 'mock_kz_1',
          'title': {'kazakh': 'Қазақ әліпбиі', 'russian': 'Казахский алфавит'},
          'description': {'kazakh': 'Негізгі әріптер мен дыбыстар', 'russian': 'Основные буквы и звуки'},
          'language': 'kazakh',
          'category': 'alphabet',
          'difficulty': 'easy',
          'duration': 300,
          'totalPoints': 100,
          'passingScore': 70,
          'questionCount': 4,
        },
        {
          '_id': 'mock_kz_2',
          'title': {'kazakh': 'Қазақша сөздер', 'russian': 'Казахские слова'},
          'description': {'kazakh': 'Күнделікті сөздер', 'russian': 'Повседневные слова'},
          'language': 'kazakh',
          'category': 'vocabulary',
          'difficulty': 'easy',
          'duration': 300,
          'totalPoints': 100,
          'passingScore': 60,
          'questionCount': 4,
        },
        {
          '_id': 'mock_kz_3',
          'title': {'kazakh': 'Қазақ грамматикасы', 'russian': 'Казахская грамматика'},
          'description': {'kazakh': 'Негізгі грамматикалық ережелер', 'russian': 'Основные грамматические правила'},
          'language': 'kazakh',
          'category': 'grammar',
          'difficulty': 'medium',
          'duration': 450,
          'totalPoints': 150,
          'passingScore': 80,
          'questionCount': 6,
        },
      ];
      _log('Қазақша уақытша тесттер қосылды: ${_tests.length}', type: '✅');
    } else if (language == 'russian') {
      _tests = [
        {
          '_id': 'mock_ru_1',
          'title': {'kazakh': 'Қазақ әліпбиі (орысша)', 'russian': 'Казахский алфавит (на русском)'},
          'description': {'kazakh': 'Қазақшаны орыс тілінде үйрену', 'russian': 'Изучение казахского на русском'},
          'language': 'russian',
          'category': 'alphabet',
          'difficulty': 'easy',
          'duration': 300,
          'totalPoints': 100,
          'passingScore': 70,
          'questionCount': 4,
        },
        {
          '_id': 'mock_ru_2',
          'title': {'kazakh': 'Қазақша сөздер (орысша)', 'russian': 'Казахские слова (на русском)'},
          'description': {'kazakh': 'Қазақ сөздерді орыс тілінде', 'russian': 'Казахские слова на русском'},
          'language': 'russian',
          'category': 'vocabulary',
          'difficulty': 'easy',
          'duration': 300,
          'totalPoints': 100,
          'passingScore': 60,
          'questionCount': 4,
        },
      ];
      _log('Орысша уақытша тесттер қосылды: ${_tests.length}', type: '✅');
    }
    
    notifyListeners();
  }
  
  // ==================== УАҚЫТША ТЕСТ (ТОЛЫҚ) ====================
  Map<String, dynamic> getMockTest(String testId) {
    _log('Уақытша тест жасалып тұр: $testId', type: '➕');
    
    return {
      '_id': testId,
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
      'passingScore': 70,
      'questionCount': 5,
      'questions': [
        {
          '_id': 'q1',
          'question': {
            'kazakh': '«Әже» сөзінің бірінші әрпі қандай?',
            'russian': 'Какая первая буква в слове "Әже"?'
          },
          'options': [
            {'_id': 'o1', 'text': {'kazakh': 'Ә', 'russian': 'Ә'}},
            {'_id': 'o2', 'text': {'kazakh': 'А', 'russian': 'А'}},
            {'_id': 'o3', 'text': {'kazakh': 'Э', 'russian': 'Э'}},
            {'_id': 'o4', 'text': {'kazakh': 'Е', 'russian': 'Е'}},
          ],
          'correctAnswer': 0,
          'points': 20,
          'explanation': {
            'kazakh': '«Ә» әрпі қазақ тілінің ерекше әрпі',
            'russian': 'Буква "Ә" - особая казахская буква'
          }
        },
        {
          '_id': 'q2',
          'question': {
            'kazakh': '«Үй» сөзі қалай айтылады?',
            'russian': 'Как произносится слово "Үй"?'
          },
          'options': [
            {'_id': 'o5', 'text': {'kazakh': '[үй]', 'russian': '[үй]'}},
            {'_id': 'o6', 'text': {'kazakh': '[уй]', 'russian': '[уй]'}},
            {'_id': 'o7', 'text': {'kazakh': '[ой]', 'russian': '[ой]'}},
            {'_id': 'o8', 'text': {'kazakh': '[ый]', 'russian': '[ый]'}},
          ],
          'correctAnswer': 0,
          'points': 20,
          'explanation': {
            'kazakh': '«Ү» әрпі «ү» дыбысын береді',
            'russian': 'Буква "Ү" дает звук "ү"'
          }
        },
        {
          '_id': 'q3',
          'question': {
            'kazakh': '«Қала» сөзінің бірінші әрпі қандай?',
            'russian': 'Какая первая буква в слове "Қала"?'
          },
          'options': [
            {'_id': 'o9', 'text': {'kazakh': 'Қ', 'russian': 'Қ'}},
            {'_id': 'o10', 'text': {'kazakh': 'К', 'russian': 'К'}},
            {'_id': 'o11', 'text': {'kazakh': 'Г', 'russian': 'Г'}},
            {'_id': 'o12', 'text': {'kazakh': 'Х', 'russian': 'Х'}},
          ],
          'correctAnswer': 0,
          'points': 20,
          'explanation': {
            'kazakh': '«Қ» әрпі қазақ тілінде ғана бар',
            'russian': 'Буква "Қ" существует только в казахском языке'
          }
        },
        {
          '_id': 'q4',
          'question': {
            'kazakh': '«Өрмекші» сөзінің бірінші әрпі қандай?',
            'russian': 'Какая первая буква в слове "Өрмекші"?'
          },
          'options': [
            {'_id': 'o13', 'text': {'kazakh': 'Ө', 'russian': 'Ө'}},
            {'_id': 'o14', 'text': {'kazakh': 'О', 'russian': 'О'}},
            {'_id': 'o15', 'text': {'kazakh': 'Ё', 'russian': 'Ё'}},
            {'_id': 'o16', 'text': {'kazakh': 'Е', 'russian': 'Е'}},
          ],
          'correctAnswer': 0,
          'points': 20,
          'explanation': {
            'kazakh': '«Ө» әрпі қазақ тілінің ерекше әрпі',
            'russian': 'Буква "Ө" - особая казахская буква'
          }
        },
        {
          '_id': 'q5',
          'question': {
            'kazakh': '«Ы» дыбысы қандай сөздерде кездеседі?',
            'russian': 'В каких словах встречается звук "Ы"?'
          },
          'options': [
            {'_id': 'o17', 'text': {'kazakh': 'Ымырт, ырғақ', 'russian': 'Ымырт, ырғақ'}},
            {'_id': 'o18', 'text': {'kazakh': 'Ирім, иіс', 'russian': 'Ирім, иіс'}},
            {'_id': 'o19', 'text': {'kazakh': 'Урпақ, үлкен', 'russian': 'Урпақ, үлкен'}},
            {'_id': 'o20', 'text': {'kazakh': 'Эрмен, эра', 'russian': 'Эрмен, эра'}},
          ],
          'correctAnswer': 0,
          'points': 20,
          'explanation': {
            'kazakh': '«Ы» әрпі де қазақ тілінде ғана бар',
            'russian': 'Буква "Ы" также существует только в казахском языке'
          }
        },
      ]
    };
  }
  
  // ==================== ТЕСТТЕРДІ СҮЗУ ====================
  List<dynamic> getTestsByLanguage(String language) {
    return _tests.where((test) => test['language'] == language).toList();
  }
  
  List<dynamic> getTestsByCategory(String language, String category) {
    return _tests.where((test) => 
      test['language'] == language && test['category'] == category
    ).toList();
  }
  
  // ==================== ТЕСТТІ ТАБУ ====================
  Map<String, dynamic>? findTestById(String testId) {
    try {
      return _tests.firstWhere((test) => test['_id'] == testId);
    } catch (e) {
      return null;
    }
  }
}