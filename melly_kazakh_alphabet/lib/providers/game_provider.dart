// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class GameProvider with ChangeNotifier {
//   List<dynamic> _games = [];
//   bool _isLoading = false;
//   Map<String, dynamic>? _currentGame;
  
//   List<dynamic> get games => _games;
//   bool get isLoading => _isLoading;
//   Map<String, dynamic>? get currentGame => _currentGame;
  
//   Future<void> fetchGames(String language) async {
//     _isLoading = true;
//     notifyListeners();
    
//     try {
//       final response = await http.get(
//         Uri.parse('http://localhost:5000/api/games/$language'),
//       );
      
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         _games = data['games'];
//       }
//     } catch (error) {
//       print('Ошибка загрузки игр: $error');
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
  
//   Future<void> fetchGame(String gameId) async {
//     _isLoading = true;
//     notifyListeners();
    
//     try {
//       final response = await http.get(
//         Uri.parse('http://localhost:5000/api/games/game/$gameId'),
//       );
      
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         _currentGame = data['game'];
//       }
//     } catch (error) {
//       print('Ошибка загрузки игры: $error');
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
  
//   Future<Map<String, dynamic>> submitGameResult(
//     String gameId, 
//     String userId, 
//     int score, 
//     int timeSpent
//   ) async {
//     try {
//       final response = await http.post(
//         Uri.parse('http://localhost:5000/api/games/submit/$gameId'),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode({
//           'userId': userId,
//           'score': score,
//           'timeSpent': timeSpent,
//         }),
//       );
      
//       if (response.statusCode == 200) {
//         return json.decode(response.body);
//       }
//       return {'success': false, 'message': 'Ошибка сервера'};
//     } catch (error) {
//       return {'success': false, 'message': error.toString()};
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'dart:math';

class GameProvider with ChangeNotifier {
  // ==================== ДЕРЕКТЕР ====================
  List<Map<String, dynamic>> _games = [];
  bool _isLoading = false;
  
  List<Map<String, dynamic>> get games => _games;
  bool get isLoading => _isLoading;
  
  // ==================== ҚАЗАҚ ӘЛІПБИІ ====================
  static final List<String> _kazakhAlphabet = [
    'Ә', 'І', 'Ң', 'Ғ', 'Ү', 'Ұ', 'Қ', 'Ө', 'Һ',
    'А', 'Б', 'В', 'Г', 'Ғ', 'Д', 'Е', 'Ё', 'Ж',
    'З', 'И', 'Й', 'К', 'Қ', 'Л', 'М', 'Н', 'Ң',
    'О', 'Ө', 'П', 'Р', 'С', 'Т', 'У', 'Ұ', 'Ү',
    'Ф', 'Х', 'Һ', 'Ц', 'Ч', 'Ш', 'Щ', 'Ъ', 'Ы',
    'І', 'Ь', 'Э', 'Ю', 'Я'
  ];
  
  static final Map<String, String> _letterMeanings = {
    'Ә': 'Төменгі-алдыңғы жазық дауыссыз',
    'І': 'Жіңішке дауысты',
    'Ң': 'Көмей дауыссызы',
    'Ғ': 'Күрделі дауыссыз',
    'Ү': 'Төменгі-алдыңғы дөңгелектелген',
    'Ұ': 'Ұзын дөңгелектелген',
    'Қ': 'Күрделі дауыссыз',
    'Ө': 'Төменгі-алдыңғы дөңгелектелген',
    'Һ': 'Көмей дауыссызы',
  };
  
  // ==================== ОЙЫНДАРДЫ ЖҮКТЕУ ====================
  Future<void> fetchGames(String language) async {
    print('🎮 Ойындар жасалуда: $language');
    
    Future.delayed(Duration.zero, () {
      _isLoading = true;
      notifyListeners();
    });
    
    await Future.delayed(Duration(milliseconds: 800));
    
    try {
      _games = _generateMockGames(language);
      print('✅ Ойындар дайын: ${_games.length}');
      
    } catch (error) {
      print('❌ Ойындар қатесі: $error');
      _games = _generateMockGames(language);
    } finally {
      Future.delayed(Duration.zero, () {
        _isLoading = false;
        notifyListeners();
      });
    }
  }
  
  // ==================== 15 ӘДЕМІ ОЙЫН ЖАСАУ ====================
  List<Map<String, dynamic>> _generateMockGames(String language) {
    final isKazakh = language == 'kazakh';
    final random = Random();
    
    return [
      // 1. Есте сақтау ойыны
      {
        '_id': 'memory_game_${language}_1',
        'title': {
          'kazakh': 'Есте сақтау ойыны',
          'russian': 'Игра на память'
        },
        'description': {
          'kazakh': 'Қазақ әліпбиінің әріптерін есте сақтаңыз',
          'russian': 'Запомните буквы казахского алфавита'
        },
        'language': language,
        'type': 'memory',
        'difficulty': 'easy',
        'icon': Icons.memory.codePoint, // ИСПРАВЛЕНО
        'color': Colors.purple.value,
        'timeLimit': 120,
        'points': 100,
        'maxScore': 500,
        'instruction': isKazakh 
            ? 'Карталарды ашып, бірдей әріптерді табыңыз'
            : 'Открывайте карточки и найдите одинаковые буквы',
        'gameData': {
          'cards': _kazakhAlphabet.sublist(0, 8),
          'pairsCount': 4,
        }
      },
      
      // 2. Тест ойыны
      {
        '_id': 'quiz_game_${language}_1',
        'title': {
          'kazakh': 'Қазақша тест',
          'russian': 'Казахский тест'
        },
        'description': {
          'kazakh': 'Қазақ тілі бойынша сұрақтарға жауап беріңіз',
          'russian': 'Ответьте на вопросы по казахскому языку'
        },
        'language': language,
        'type': 'quiz',
        'difficulty': 'medium',
        'icon': Icons.quiz.codePoint, // ИСПРАВЛЕНО
        'color': Colors.blue.value,
        'timeLimit': 180,
        'points': 150,
        'maxScore': 750,
        'instruction': isKazakh 
            ? 'Сұрақтарға дұрыс жауап беріңіз'
            : 'Дайте правильные ответы на вопросы',
        'gameData': {
          'questionsCount': 10,
          'optionsCount': 4,
        }
      },
      
      // 3. Сәйкестендіру ойыны
      {
        '_id': 'matching_game_${language}_1',
        'title': {
          'kazakh': 'Сәйкестендіру',
          'russian': 'Сопоставление'
        },
        'description': {
          'kazakh': 'Әріптер мен олардың дыбысталуын сәйкестендіріңіз',
          'russian': 'Сопоставьте буквы с их произношением'
        },
        'language': language,
        'type': 'matching',
        'difficulty': 'medium',
        'icon': Icons.link.codePoint, // ИСПРАВЛЕНО
        'color': Colors.green.value,
        'timeLimit': 150,
        'points': 120,
        'maxScore': 600,
        'instruction': isKazakh 
            ? 'Әріптер мен дыбыстарды сәйкестендіріңіз'
            : 'Сопоставьте буквы и звуки',
        'gameData': {
          'pairs': _generateLetterPairs(isKazakh),
        }
      },
      
      // 4. Сөз құрастыру
      {
        '_id': 'word_game_${language}_1',
        'title': {
          'kazakh': 'Сөз құрастыру',
          'russian': 'Составление слов'
        },
        'description': {
          'kazakh': 'Әріптерден қазақша сөздер құрастырыңыз',
          'russian': 'Составляйте казахские слова из букв'
        },
        'language': language,
        'type': 'word',
        'difficulty': 'hard',
        'icon': Icons.spellcheck.codePoint, // ИСПРАВЛЕНО
        'color': Colors.orange.value,
        'timeLimit': 200,
        'points': 200,
        'maxScore': 1000,
        'instruction': isKazakh 
            ? 'Әріптерден мағыналы сөздер құрастырыңыз'
            : 'Составляйте осмысленные слова из букв',
        'gameData': {
          'words': isKazakh 
              ? ['АЛМА', 'ҮЙ', 'КІТАП', 'СУ', 'АДАМ']
              : ['ЯБЛОКО', 'ДОМ', 'КНИГА', 'ВОДА', 'ЧЕЛОВЕК'],
        }
      },
      
      // 5. Сөз табу
      {
        '_id': 'find_word_game_${language}_1',
        'title': {
          'kazakh': 'Сөз табу',
          'russian': 'Найди слово'
        },
        'description': {
          'kazakh': 'Әріптер арасынан қазақша сөздерді табыңыз',
          'russian': 'Найдите казахские слова среди букв'
        },
        'language': language,
        'type': 'find_word',
        'difficulty': 'medium',
        'icon': Icons.search.codePoint, // ИСПРАВЛЕНО
        'color': Colors.red.value,
        'timeLimit': 160,
        'points': 130,
        'maxScore': 650,
        'instruction': isKazakh 
            ? 'Әріптер арасынан жасырын сөздерді табыңыз'
            : 'Найдите скрытые слова среди букв',
      },
      
      // 6. Дыбыс тану
      {
        '_id': 'sound_game_${language}_1',
        'title': {
          'kazakh': 'Дыбыс тану',
          'russian': 'Распознавание звуков'
        },
        'description': {
          'kazakh': 'Қазақ әріптерінің дыбысталуын таныңыз',
          'russian': 'Распознавайте произношение казахских букв'
        },
        'language': language,
        'type': 'sound',
        'difficulty': 'easy',
        'icon': Icons.hearing.codePoint, // ИСПРАВЛЕНО
        'color': Colors.teal.value,
        'timeLimit': 140,
        'points': 110,
        'maxScore': 550,
        'instruction': isKazakh 
            ? 'Дыбыстарды тыңдап, әріптерді табыңыз'
            : 'Слушайте звуки и найдите буквы',
      },
      
      // 7. Әріп құлып
      {
        '_id': 'letter_lock_${language}_1',
        'title': {
          'kazakh': 'Әріп құлып',
          'russian': 'Буквенный замок'
        },
        'description': {
          'kazakh': 'Әріптерден құлыпты шешіңіз',
          'russian': 'Разгадайте замок из букв'
        },
        'language': language,
        'type': 'puzzle',
        'difficulty': 'hard',
        'icon': Icons.lock_open.codePoint, // ИСПРАВЛЕНО
        'color': Colors.deepPurple.value,
        'timeLimit': 240,
        'points': 250,
        'maxScore': 1250,
        'instruction': isKazakh 
            ? 'Әріптер кодтарын шешіңіз'
            : 'Разгадайте буквенные коды',
      },
      
      // 8. Сөздерді тапқырлау
      {
        '_id': 'word_chain_${language}_1',
        'title': {
          'kazakh': 'Сөздер тізбегі',
          'russian': 'Цепочка слов'
        },
        'description': {
          'kazakh': 'Соңғы әріп бойынша жаңа сөз құрастырыңыз',
          'russian': 'Составляйте новые слова по последней букве'
        },
        'language': language,
        'type': 'chain',
        'difficulty': 'medium',
        'icon': Icons.account_tree.codePoint, // ИСПРАВЛЕНО
        'color': Colors.amber.value,
        'timeLimit': 180,
        'points': 150,
        'maxScore': 750,
        'instruction': isKazakh 
            ? 'Соңғы әріп бойынша жаңа сөз табыңыз'
            : 'Найдите новое слово по последней букве',
      },
      
      // 9. Әріптер сынығы
      {
        '_id': 'letter_puzzle_${language}_1',
        'title': {
          'kazakh': 'Әріптер сынығы',
          'russian': 'Буквенная головоломка'
        },
        'description': {
          'kazakh': 'Сынық әріптерден толық әріп құрастырыңыз',
          'russian': 'Соберите целую букву из частей'
        },
        'language': language,
        'type': 'puzzle',
        'difficulty': 'hard',
        'icon': Icons.extension.codePoint, // ИСПРАВЛЕНО
        'color': Colors.pink.value,
        'timeLimit': 220,
        'points': 180,
        'maxScore': 900,
        'instruction': isKazakh 
            ? 'Сынық әріп бөліктерін құрастырыңыз'
            : 'Соберите букву из частей',
      },
      
      // 10. Тезу жылдамдығы
      {
        '_id': 'typing_game_${language}_1',
        'title': {
          'kazakh': 'Тезу жылдамдығы',
          'russian': 'Скорость набора'
        },
        'description': {
          'kazakh': 'Қазақ әріптерін жылдам тезіңіз',
          'russian': 'Быстро набирайте казахские буквы'
        },
        'language': language,
        'type': 'typing',
        'difficulty': 'hard',
        'icon': Icons.keyboard.codePoint, // ИСПРАВЛЕНО
        'color': Colors.brown.value,
        'timeLimit': 120,
        'points': 100,
        'maxScore': 500,
        'instruction': isKazakh 
            ? 'Көрсетілген әріптерді жылдам тезіңіз'
            : 'Быстро набирайте показанные буквы',
      },
      
      // 11. Сөздер қоры
      {
        '_id': 'vocabulary_game_${language}_1',
        'title': {
          'kazakh': 'Сөздер қоры',
          'russian': 'Словарный запас'
        },
        'description': {
          'kazakh': 'Қазақша сөздердің мағыналарын таныңыз',
          'russian': 'Узнавайте значения казахских слов'
        },
        'language': language,
        'type': 'vocabulary',
        'difficulty': 'medium',
        'icon': Icons.menu_book.codePoint, // ИСПРАВЛЕНО
        'color': Colors.indigo.value,
        'timeLimit': 190,
        'points': 160,
        'maxScore': 800,
        'instruction': isKazakh 
            ? 'Сөздердің мағыналарын табыңыз'
            : 'Найдите значения слов',
      },
      
      // 12. Әріптер айнасы
      {
        '_id': 'mirror_letters_${language}_1',
        'title': {
          'kazakh': 'Әріптер айнасы',
          'russian': 'Зеркало букв'
        },
        'description': {
          'kazakh': 'Айналанған әріптерді таныңыз',
          'russian': 'Узнавайте отраженные буквы'
        },
        'language': language,
        'type': 'mirror',
        'difficulty': 'hard',
        'icon': Icons.flip.codePoint, // ИСПРАВЛЕНО
        'color': Colors.cyan.value,
        'timeLimit': 170,
        'points': 140,
        'maxScore': 700,
        'instruction': isKazakh 
            ? 'Айналанған әріптерді анықтаңыз'
            : 'Определите отраженные буквы',
      },
      
      // 13. Сөз жарысы
      {
        '_id': 'word_race_${language}_1',
        'title': {
          'kazakh': 'Сөз жарысы',
          'russian': 'Гонка слов'
        },
        'description': {
          'kazakh': 'Қазақша сөздерді ең жылдам табыңыз',
          'russian': 'Найдите казахские слова быстрее всех'
        },
        'language': language,
        'type': 'race',
        'difficulty': 'medium',
        'icon': Icons.directions_run.codePoint, // ИСПРАВЛЕНО
        'color': Colors.lightGreen.value,
        'timeLimit': 100,
        'points': 90,
        'maxScore': 450,
        'instruction': isKazakh 
            ? 'Сөздерді мүмкіндігінше жылдам табыңыз'
            : 'Найдите слова как можно быстрее',
      },
      
      // 14. Әліпби лабиринті
      {
        '_id': 'alphabet_maze_${language}_1',
        'title': {
          'kazakh': 'Әліпби лабиринті',
          'russian': 'Алфавитный лабиринт'
        },
        'description': {
          'kazakh': 'Әріптер тізбегімен лабиринтте жүріңіз',
          'russian': 'Пройдите лабиринт по буквам'
        },
        'language': language,
        'type': 'maze',
        'difficulty': 'hard',
        'icon': Icons.explore.codePoint, // ИСПРАВЛЕНО
        'color': Colors.deepOrange.value,
        'timeLimit': 300,
        'points': 300,
        'maxScore': 1500,
        'instruction': isKazakh 
            ? 'Әріптер тізбегімен лабиринтте жол табыңыз'
            : 'Найдите путь по буквам в лабиринте',
      },
      
      // 15. Көлемдік әріптер
      {
        '_id': '3d_letters_${language}_1',
        'title': {
          'kazakh': 'Көлемдік әріптер',
          'russian': 'Объемные буквы'
        },
        'description': {
          'kazakh': 'Қазақ әріптерінің 3D пішіндерін таныңыз',
          'russian': 'Узнавайте 3D формы казахских букв'
        },
        'language': language,
        'type': '3d',
        'difficulty': 'hard',
        'icon': Icons.threed_rotation.codePoint, // ИСПРАВЛЕНО
        'color': Colors.lime.value,
        'timeLimit': 200,
        'points': 180,
        'maxScore': 900,
        'instruction': isKazakh 
            ? 'Көлемдік әріптерді анықтаңыз'
            : 'Определите объемные буквы',
      },
    ];
  }
  
  List<Map<String, dynamic>> _generateLetterPairs(bool isKazakh) {
    return [
      {'letter': 'Ә', 'sound': isKazakh ? 'Әуе' : 'Аэро'},
      {'letter': 'Ң', 'sound': isKazakh ? 'Ыңғай' : 'Носовой'},
      {'letter': 'Ү', 'sound': isKazakh ? 'Үй' : 'Дом'},
      {'letter': 'Қ', 'sound': isKazakh ? 'Қала' : 'Город'},
      {'letter': 'Ө', 'sound': isKazakh ? 'Өзен' : 'Река'},
    ];
  }
  
  // ==================== ОЙЫН ТАБУ ====================
  Map<String, dynamic>? findGameById(String gameId) {
    try {
      return _games.firstWhere((game) => game['_id'] == gameId);
    } catch (e) {
      return null;
    }
  }
}