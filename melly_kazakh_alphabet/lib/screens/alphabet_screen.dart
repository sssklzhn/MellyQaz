// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'dart:html' as html; // HTML5 Audio үшін
// import '../providers/language_provider.dart';

// class AlphabetScreen extends StatefulWidget {
//   const AlphabetScreen({Key? key}) : super(key: key);
  
//   @override
//   _AlphabetScreenState createState() => _AlphabetScreenState();
// }

// class _AlphabetScreenState extends State<AlphabetScreen> {
//   List<dynamic> _letters = [];
//   bool _isLoading = true;
//   Map<String, html.AudioElement> _audioElements = {};
  
//   // Қазақ әліпбиі - БАРЛЫҚ 42 ӘРІП
//   final List<Map<String, dynamic>> _kazakhAlphabetData = [
//     {
//       'letter': 'А',
//       'language': 'kazakh',
//       'pronunciation': 'а',
//       'wordExample': {'kazakh': 'Алма', 'russian': 'Яблоко'},
//       'imageUrl': 'assets/images/alphabet/9.jpg',
//       'soundUrl': 'assets/sounds/kazakh/9.mp3',
//       'order': 1
//     },
//     {
//       'letter': 'Ә',
//       'language': 'kazakh',
//       'pronunciation': 'æ',
//       'wordExample': {'kazakh': 'Әже', 'russian': 'Бабушка'},
//       'imageUrl': 'assets/images/alphabet/1.jpg',
//       'soundUrl': 'assets/sounds/kazakh/1.mp3',
//       'order': 2
//     },
//     {
//       'letter': 'Б',
//       'language': 'kazakh',
//       'pronunciation': 'б',
//       'wordExample': {'kazakh': 'Бауыр', 'russian': 'Печень'},
//       'imageUrl': 'assets/images/alphabet/10.jpg',
//       'soundUrl': 'assets/sounds/kazakh/3.mp3',
//       'order': 3
//     },
//     {
//       'letter': 'В',
//       'language': 'kazakh',
//       'pronunciation': 'в',
//       'wordExample': {'kazakh': 'Вагон', 'russian': 'Вагон'},
//       'imageUrl': 'assets/images/alphabet/11.jpg',
//       'soundUrl': 'assets/sounds/kazakh/4.mp3',
//       'order': 4
//     },
//     {
//       'letter': 'Г',
//       'language': 'kazakh',
//       'pronunciation': 'г',
//       'wordExample': {'kazakh': 'Гүл', 'russian': 'Цветок'},
//       'imageUrl': 'assets/images/alphabet/12.jpg',
//       'soundUrl': 'assets/sounds/kazakh/5.mp3',
//       'order': 5
//     },
//     {
//       'letter': 'Ғ',
//       'language': 'kazakh',
//       'pronunciation': 'ғ',
//       'wordExample': {'kazakh': 'Ғарыш', 'russian': 'Космос'},
//       'imageUrl': 'assets/images/alphabet/4.jpg',
//       'soundUrl': 'assets/sounds/kazakh/4.mp3',
//       'order': 6
//     },
//     {
//       'letter': 'Д',
//       'language': 'kazakh',
//       'pronunciation': 'д',
//       'wordExample': {'kazakh': 'Дос', 'russian': 'Друг'},
//       'imageUrl': 'assets/images/alphabet/13.jpg',
//       'soundUrl': 'assets/sounds/kazakh/7.mp3',
//       'order': 7
//     },
//     {
//       'letter': 'Е',
//       'language': 'kazakh',
//       'pronunciation': 'е',
//       'wordExample': {'kazakh': 'Елік', 'russian': 'Косуля'},
//       'imageUrl': 'assets/images/alphabet/14.jpg',
//       'soundUrl': 'assets/sounds/kazakh/14.mp3',
//       'order': 8
//     },
//     {
//       'letter': 'Ё',
//       'language': 'kazakh',
//       'pronunciation': 'ё',
//       'wordExample': {'kazakh': 'Ёлка', 'russian': 'Ёлка'},
//       'imageUrl': 'assets/images/alphabet/15.jpg',
//       'soundUrl': 'assets/sounds/kazakh/9.mp3',
//       'order': 9
//     },
//     {
//       'letter': 'Ж',
//       'language': 'kazakh',
//       'pronunciation': 'ж',
//       'wordExample': {'kazakh': 'Жол', 'russian': 'Дорога'},
//       'imageUrl': 'assets/images/alphabet/16.jpg',
//       'soundUrl': 'assets/sounds/kazakh/10.mp3',
//       'order': 10
//     },
//     {
//       'letter': 'З',
//       'language': 'kazakh',
//       'pronunciation': 'з',
//       'wordExample': {'kazakh': 'Зеңбірек', 'russian': 'Пушка'},
//       'imageUrl': 'assets/images/alphabet/17.jpg',
//       'soundUrl': 'assets/sounds/kazakh/11.mp3',
//       'order': 11
//     },
//     {
//       'letter': 'И',
//       'language': 'kazakh',
//       'pronunciation': 'и',
//       'wordExample': {'kazakh': 'Ит', 'russian': 'Собака'},
//       'imageUrl': 'assets/images/alphabet/18.jpg',
//       'soundUrl': 'assets/sounds/kazakh/18.mp3',
//       'order': 12
//     },
//     {
//       'letter': 'Й',
//       'language': 'kazakh',
//       'pronunciation': 'й',
//       'wordExample': {'kazakh': 'Йод', 'russian': 'Йод'},
//       'imageUrl': 'assets/images/alphabet/19.jpg',
//       'soundUrl': 'assets/sounds/kazakh/13.mp3',
//       'order': 13
//     },
//     {
//       'letter': 'К',
//       'language': 'kazakh',
//       'pronunciation': 'к',
//       'wordExample': {'kazakh': 'Кітап', 'russian': 'Книга'},
//       'imageUrl': 'assets/images/alphabet/20.jpg',
//       'soundUrl': 'assets/sounds/kazakh/14.mp3',
//       'order': 14
//     },
//     {
//       'letter': 'Қ',
//       'language': 'kazakh',
//       'pronunciation': 'қ',
//       'wordExample': {'kazakh': 'Қазақ', 'russian': 'Казах'},
//       'imageUrl': 'assets/images/alphabet/5.jpg',
//       'soundUrl': 'assets/sounds/kazakh/5.mp3',
//       'order': 15
//     },
//     {
//       'letter': 'Л',
//       'language': 'kazakh',
//       'pronunciation': 'л',
//       'wordExample': {'kazakh': 'Лақ', 'russian': 'Лебедь'},
//       'imageUrl': 'assets/images/alphabet/21.jpg',
//       'soundUrl': 'assets/sounds/kazakh/16.mp3',
//       'order': 16
//     },
//     {
//       'letter': 'М',
//       'language': 'kazakh',
//       'pronunciation': 'м',
//       'wordExample': {'kazakh': 'Мектеп', 'russian': 'Школа'},
//       'imageUrl': 'assets/images/alphabet/22.jpg',
//       'soundUrl': 'assets/sounds/kazakh/17.mp3',
//       'order': 17
//     },
//     {
//       'letter': 'Н',
//       'language': 'kazakh',
//       'pronunciation': 'н',
//       'wordExample': {'kazakh': 'Нан', 'russian': 'Хлеб'},
//       'imageUrl': 'assets/images/alphabet/23.jpg',
//       'soundUrl': 'assets/sounds/kazakh/18.mp3',
//       'order': 18
//     },
//     {
//       'letter': 'Ң',
//       'language': 'kazakh',
//       'pronunciation': 'ң',
//       'wordExample': {'kazakh': 'Сағат', 'russian': 'Часы'},
//       'imageUrl': 'assets/images/alphabet/6.jpg',
//       'soundUrl': 'assets/sounds/kazakh/6.mp3',
//       'order': 19
//     },
//     {
//       'letter': 'О',
//       'language': 'kazakh',
//       'pronunciation': 'о',
//       'wordExample': {'kazakh': 'Ою', 'russian': 'Ою'},
//       'imageUrl': 'assets/images/alphabet/43.jpg',
//       'soundUrl': 'assets/sounds/kazakh/24.mp3',
//       'order': 20
//     },
//     {
//       'letter': 'Ө',
//       'language': 'kazakh',
//       'pronunciation': 'ө',
//       'wordExample': {'kazakh': 'Өрмек', 'russian': 'Паутина'},
//       'imageUrl': 'assets/images/alphabet/2.jpg',
//       'soundUrl': 'assets/sounds/kazakh/2.mp3',
//       'order': 21
//     },
//     {
//       'letter': 'П',
//       'language': 'kazakh',
//       'pronunciation': 'п',
//       'wordExample': {'kazakh': 'Парта', 'russian': 'Парта'},
//       'imageUrl': 'assets/images/alphabet/25.jpg',
//       'soundUrl': 'assets/sounds/kazakh/22.mp3',
//       'order': 22
//     },
//     {
//       'letter': 'Р',
//       'language': 'kazakh',
//       'pronunciation': 'р',
//       'wordExample': {'kazakh': 'Ракета', 'russian': 'Ракета'},
//       'imageUrl': 'assets/images/alphabet/26.jpg',
//       'soundUrl': 'assets/sounds/kazakh/23.mp3',
//       'order': 23
//     },
//     {
//       'letter': 'С',
//       'language': 'kazakh',
//       'pronunciation': 'с',
//       'wordExample': {'kazakh': 'Сүт', 'russian': 'Сүт'},
//       'imageUrl': 'assets/images/alphabet/27.jpg',
//       'soundUrl': 'assets/sounds/kazakh/24.mp3',
//       'order': 24
//     },
//     {
//       'letter': 'Т',
//       'language': 'kazakh',
//       'pronunciation': 'т',
//       'wordExample': {'kazakh': 'Тау', 'russian': 'Тау'},
//       'imageUrl': 'assets/images/alphabet/28.jpg',
//       'soundUrl': 'assets/sounds/kazakh/25.mp3',
//       'order': 25
//     },
//     {
//       'letter': 'У',
//       'language': 'kazakh',
//       'pronunciation': 'у',
//       'wordExample': {'kazakh': 'Уық', 'russian': 'Уық'},
//       'imageUrl': 'assets/images/alphabet/29.jpg',
//       'soundUrl': 'assets/sounds/kazakh/29.mp3',
//       'order': 26
//     },
//     {
//       'letter': 'Ұ',
//       'language': 'kazakh',
//       'pronunciation': 'ұ',
//       'wordExample': {'kazakh': 'Ұшақ', 'russian': 'Ұшақ'},
//       'imageUrl': 'assets/images/alphabet/7.jpg',
//       'soundUrl': 'assets/sounds/kazakh/7.mp3',
//       'order': 27
//     },
//     {
//       'letter': 'Ү',
//       'language': 'kazakh',
//       'pronunciation': 'ү',
//       'wordExample': {'kazakh': 'Үй', 'russian': 'Үй'},
//       'imageUrl': 'assets/images/alphabet/3.jpg',
//       'soundUrl': 'assets/sounds/kazakh/3.mp3',
//       'order': 28
//     },
//     {
//       'letter': 'Ф',
//       'language': 'kazakh',
//       'pronunciation': 'ф',
//       'wordExample': {'kazakh': 'Футбол', 'russian': 'Футбол'},
//       'imageUrl': 'assets/images/alphabet/30.jpg',
//       'soundUrl': 'assets/sounds/kazakh/29.mp3',
//       'order': 29
//     },
//     {
//       'letter': 'Х',
//       'language': 'kazakh',
//       'pronunciation': 'х',
//       'wordExample': {'kazakh': 'Хат', 'russian': 'Хат'},
//       'imageUrl': 'assets/images/alphabet/31.jpg',
//       'soundUrl': 'assets/sounds/kazakh/30.mp3',
//       'order': 30
//     },
//     {
//       'letter': 'Һ',
//       'language': 'kazakh',
//       'pronunciation': 'һ',
//       'wordExample': {'kazakh': 'Айдаһар', 'russian': 'Индия'},
//       'imageUrl': 'assets/images/alphabet/8.jpg',
//       'soundUrl': 'assets/sounds/kazakh/8.mp3',
//       'order': 31
//     },
//     {
//       'letter': 'Ц',
//       'language': 'kazakh',
//       'pronunciation': 'ц',
//       'wordExample': {'kazakh': 'Цирк', 'russian': 'Цирк'},
//       'imageUrl': 'assets/images/alphabet/32.jpg',
//       'soundUrl': 'assets/sounds/kazakh/32.mp3',
//       'order': 32
//     },
//     {
//       'letter': 'Ч',
//       'language': 'kazakh',
//       'pronunciation': 'ч',
//       'wordExample': {'kazakh': 'Чемпион', 'russian': 'Чемпион'},
//       'imageUrl': 'assets/images/alphabet/33.jpg',
//       'soundUrl': 'assets/sounds/kazakh/33.mp3',
//       'order': 33
//     },
//     {
//       'letter': 'Ш',
//       'language': 'kazakh',
//       'pronunciation': 'ш',
//       'wordExample': {'kazakh': 'Шахмат', 'russian': 'Шахмат'},
//       'imageUrl': 'assets/images/alphabet/34.jpg',
//       'soundUrl': 'assets/sounds/kazakh/34.mp3',
//       'order': 34
//     },
//     {
//       'letter': 'Щ',
//       'language': 'kazakh',
//       'pronunciation': 'щ',
//       'wordExample': {'kazakh': 'Щётка', 'russian': 'Щётка'},
//       'imageUrl': 'assets/images/alphabet/35.jpg',
//       'soundUrl': 'assets/sounds/kazakh/35.mp3',
//       'order': 35
//     },
//     {
//       'letter': 'Ъ',
//       'language': 'kazakh',
//       'pronunciation': 'Айыру белгісі',
//       'wordExample': {'kazakh': 'Ъ', 'russian': 'Айыру белгісі'},
//       'imageUrl': 'assets/images/alphabet/36.jpg',
//       'soundUrl': 'assets/sounds/kazakh/36.mp3',
//       'order': 36
//     },
//     {
//       'letter': 'Ы',
//       'language': 'kazakh',
//       'pronunciation': 'ы',
//       'wordExample': {'kazakh': 'Ыдыс', 'russian': 'Посуда'},
//       'imageUrl': 'assets/images/alphabet/37.jpg',
//       'soundUrl': 'assets/sounds/kazakh/37.mp3',
//       'order': 37
//     },
//     {
//       'letter': 'І',
//       'language': 'kazakh',
//       'pronunciation': 'і',
//       'wordExample': {'kazakh': 'Ірімшік', 'russian': 'Ірімшік'},
//       'imageUrl': 'assets/images/alphabet/38.jpg',
//       'soundUrl': 'assets/sounds/kazakh/38.mp3',
//       'order': 38
//     },
//     {
//       'letter': 'Ь',
//       'language': 'kazakh',
//       'pronunciation': 'Жұмсақ белгісі',
//       'wordExample': {'kazakh': 'Ь', 'russian': 'Жұмсақ белгісі'},
//       'imageUrl': 'assets/images/alphabet/39.jpg',
//       'soundUrl': 'assets/sounds/kazakh/39.mp3',
//       'order': 39
//     },
//     {
//       'letter': 'Э',
//       'language': 'kazakh',
//       'pronunciation': 'э',
//       'wordExample': {'kazakh': 'Экскаватор', 'russian': 'Экскаватор'},
//       'imageUrl': 'assets/images/alphabet/40.jpg',
//       'soundUrl': 'assets/sounds/kazakh/40.mp3',
//       'order': 40
//     },
//     {
//       'letter': 'Ю',
//       'language': 'kazakh',
//       'pronunciation': 'ю',
//       'wordExample': {'kazakh': 'Юла', 'russian': 'Юла'},
//       'imageUrl': 'assets/images/alphabet/41.jpg',
//       'soundUrl': 'assets/sounds/kazakh/41.mp3',
//       'order': 41
//     },
//     {
//       'letter': 'Я',
//       'language': 'kazakh',
//       'pronunciation': 'я',
//       'wordExample': {'kazakh': 'Яхта', 'russian': 'Яхта'},
//       'imageUrl': 'assets/images/alphabet/42.jpg',
//       'soundUrl': 'assets/sounds/kazakh/42.mp3',
//       'order': 42
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _loadLetters();
//   }
  
//   Future<void> _loadLetters() async {
//     try {
//       // Файлдарды жүктеп, аудио элементтерін дайындау
//       for (var letter in _kazakhAlphabetData) {
//         String soundUrl = letter['soundUrl'];
//         if (!_audioElements.containsKey(soundUrl)) {
//           try {
//             // HTML5 Audio элементін жасау
//             final audio = html.AudioElement();
//             audio.src = soundUrl;
//             audio.preload = 'auto';
//             _audioElements[soundUrl] = audio;
//             print('Аудио элементі дайындалды: $soundUrl');
//           } catch (e) {
//             print('Аудио элементін жасау қатесі: $e');
//           }
//         }
//       }
      
//       _kazakhAlphabetData.sort((a, b) => a['order'].compareTo(b['order']));
      
//       setState(() {
//         _letters = _kazakhAlphabetData;
//         _isLoading = false;
//       });
//     } catch (e) {
//       print('Әріптерді жүктеу қатесі: $e');
//       setState(() {
//         _letters = _kazakhAlphabetData;
//         _isLoading = false;
//       });
//     }
//   }
  
//   Future<void> _playSound(String soundUrl) async {
//     try {
//       print('HTML5 Audio арқылы ойнату: $soundUrl');
      
//       // Барлық аудио элементтерін тоқтату
//       _stopAllSounds();
      
//       // Берілген аудио элементін табу
//       final audio = _audioElements[soundUrl];
      
//       if (audio != null) {
//         // Аудионы қайта бастау
//         audio.currentTime = 0;
//         await audio.play();
        
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Қазақша дыбыс ойнатылуда...'),
//             duration: Duration(milliseconds: 800),
//             backgroundColor: Colors.green,
//           ),
//         );
        
//         // Аудио аяқталғанда қайта бастауға мүмкіндік беру
//         audio.onEnded.listen((event) {
//           print('Аудио аяқталды: $soundUrl');
//         });
        
//       } else {
//         print('Аудио элементі табылмады: $soundUrl');
//         _showError('Дыбыс файлы жоқ');
//       }
      
//     } catch (e) {
//       print('HTML5 Audio ойнату қатесі: $e');
//       _showError('Дыбыс ойнату қатесі');
//     }
//   }
  
//   void _stopAllSounds() {
//     for (var audio in _audioElements.values) {
//       try {
//         audio.pause();
//         audio.currentTime = 0;
//       } catch (e) {
//         print('Аудио тоқтату қатесі: $e');
//       }
//     }
//   }
  
//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         duration: Duration(seconds: 1),
//         backgroundColor: Colors.red,
//       ),
//     );
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final language = Provider.of<LanguageProvider>(context);
//     final strings = language.strings;
    
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(strings['alphabet']!),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.stop),
//             onPressed: _stopAllSounds,
//             tooltip: 'Барлық дыбыстарды тоқтату',
//           ),
//         ],
//       ),
//       body: _isLoading
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(
//                       Theme.of(context).primaryColor,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Text(
//                     strings['loading']!,
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Theme.of(context).primaryColor,
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           : LayoutBuilder(
//               builder: (context, constraints) {
//                 // Телефон режимінде (ені аз болса)
//                 bool isMobile = constraints.maxWidth < 600;
                
//                 return ListView(
//                   physics: const BouncingScrollPhysics(),
//                   padding: const EdgeInsets.all(12.0),
//                   children: [
//                     // Қазақ әліпбиі туралы ақпарат
//                     Container(
//                       width: double.infinity,
//                       margin: const EdgeInsets.only(bottom: 20),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Theme.of(context).primaryColor.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Column(
//                         children: [
//                           Text(
//                             'Қазақ Әліпбиі',
//                             style: TextStyle(
//                               fontSize: 28,
//                               fontWeight: FontWeight.bold,
//                               color: Theme.of(context).primaryColor,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             '42 әріптен тұрады',
//                             style: TextStyle(
//                               fontSize: 18,
//                               color: Colors.grey[700],
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             'Әріпке басыңыз - қазақша дыбысын тыңдаңыз',
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.grey[600],
//                               fontStyle: FontStyle.italic,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             'HTML5 Audio технологиясы арқылы',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.blue,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
                    
//                     // Әліпби карточкалары
//                     GridView.builder(
//                       shrinkWrap: true,
//                       physics: const NeverScrollableScrollPhysics(),
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: isMobile ? 2 : 4, // Телефонда 2, планшетте 4
//                         crossAxisSpacing: 12,
//                         mainAxisSpacing: 12,
//                         childAspectRatio: isMobile ? 0.7 : 0.8, // Телефонда биіктеу
//                       ),
//                       itemCount: _letters.length,
//                       itemBuilder: (context, index) {
//                         final letter = _letters[index];
//                         return _buildLetterCard(letter, isMobile);
//                       },
//                     ),
                    
//                     // Қосымша ақпарат
//                     Container(
//                       margin: const EdgeInsets.only(top: 20, bottom: 30),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.blue[50],
//                         borderRadius: BorderRadius.circular(15),
//                         border: Border.all(color: Colors.blue[200]!),
//                       ),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Icon(Icons.info, color: Colors.blue),
//                               const SizedBox(width: 8),
//                               Text(
//                                 'Назар аударыңыз:',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.blue[800],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 12),
//                           Text(
//                             'Қазақ әліпбиі 42 әріптен тұрады. '
//                             'Барлық әріптердің қазақша дыбысы бар. '
//                             'HTML5 Audio технологиясы барлық заманауи браузерлерде жұмыс істейді.',
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.blue[700],
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                           const SizedBox(height: 10),
//                           ElevatedButton.icon(
//                             icon: Icon(Icons.volume_up, size: 18),
//                             label: Text('Барлық дыбыстарды тоқтату'),
//                             onPressed: _stopAllSounds,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.blue,
//                               foregroundColor: Colors.white,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//     );
//   }
  
//   Widget _buildLetterCard(Map<String, dynamic> letter, bool isMobile) {
//     final language = Provider.of<LanguageProvider>(context);
//     final currentLanguage = language.language;
    
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: InkWell(
//         onTap: () => _playSound(letter['soundUrl']),
//         borderRadius: BorderRadius.circular(15),
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Әріп (үлкенірек телефонда)
//               Text(
//                 letter['letter'],
//                 style: TextStyle(
//                   fontSize: isMobile ? 44 : 40,
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
              
//               // Оқылуы
//               SizedBox(height: isMobile ? 8 : 6),
//               if (letter['pronunciation'].isNotEmpty)
//                 Text(
//                   '[${letter['pronunciation']}]',
//                   style: TextStyle(
//                     fontSize: isMobile ? 15 : 14,
//                     color: Colors.grey[600],
//                     fontStyle: FontStyle.italic,
//                   ),
//                 ),
              
//               // Сурет (үлкенірек телефонда)
//               const SizedBox(height: 12),
//               Container(
//                 height: isMobile ? 100 : 80, // Телефонда үлкенірек
//                 width: isMobile ? 100 : 80,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.grey[100],
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 4,
//                       offset: Offset(2, 2),
//                     ),
//                   ],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                   child: _buildImageWidget(letter['imageUrl'], letter['letter']),
//                 ),
//               ),
              
//               // Мысал сөз (үлкенірек телефонда)
//               const SizedBox(height: 12),
//               Text(
//                 letter['wordExample'][currentLanguage == 'kazakh' ? 'kazakh' : 'russian'],
//                 style: TextStyle(
//                   fontSize: isMobile ? 14 : 13,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//                 textAlign: TextAlign.center,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
              
//               // Дыбыс батырмасы (үлкенірек телефонда)
//               const SizedBox(height: 10),
//               Container(
//                 width: isMobile ? 40 : 36,
//                 height: isMobile ? 40 : 36,
//                 decoration: BoxDecoration(
//                   color: Theme.of(context).primaryColor.withOpacity(0.15),
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 3,
//                       offset: Offset(1, 1),
//                     ),
//                   ],
//                 ),
//                 child: IconButton(
//                   icon: Icon(
//                     Icons.volume_up,
//                     color: Theme.of(context).primaryColor,
//                     size: isMobile ? 20 : 18,
//                   ),
//                   onPressed: () => _playSound(letter['soundUrl']),
//                   padding: EdgeInsets.zero,
//                   constraints: const BoxConstraints(),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
  
//   Widget _buildImageWidget(String imagePath, String letter) {
//     // Жолды түзету - assets/ екі рет болмауы керек
//     String correctedPath = imagePath;
//     if (imagePath.startsWith('assets/assets/')) {
//       correctedPath = imagePath.replaceFirst('assets/assets/', 'assets/');
//     }
    
//     return Image.asset(
//       correctedPath,
//       fit: BoxFit.cover,
//       errorBuilder: (context, error, stackTrace) {
//         // Егер сурет жоқ болса, әріптің өзін көрсету
//         return Container(
//           decoration: BoxDecoration(
//             color: _getLetterColor(letter),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Center(
//             child: Text(
//               letter,
//               style: TextStyle(
//                 fontSize: 36,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
  
//   // Әріпке арналған түс
//   Color _getLetterColor(String letter) {
//     // Әріпке арналған әртүрлі түстер
//     List<Color> colors = [
//       Colors.blue,
//       Colors.green,
//       Colors.orange,
//       Colors.purple,
//       Colors.teal,
//       Colors.red,
//       Colors.indigo,
//       Colors.brown,
//     ];
    
//     int index = letter.codeUnitAt(0) % colors.length;
//     return colors[index];
//   }
  
//   @override
//   void dispose() {
//     _stopAllSounds();
//     _audioElements.clear();
//     super.dispose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:html' as html; // HTML5 Audio үшін
import '../providers/language_provider.dart';

class AlphabetScreen extends StatefulWidget {
  const AlphabetScreen({Key? key}) : super(key: key);
  
  @override
  _AlphabetScreenState createState() => _AlphabetScreenState();
}

class _AlphabetScreenState extends State<AlphabetScreen> {
  List<dynamic> _letters = [];
  bool _isLoading = true;
  Map<String, html.AudioElement> _audioElements = {};
  
  // Қазақ әліпбиі - БАРЛЫҚ 42 ӘРІП
  final List<Map<String, dynamic>> _kazakhAlphabetData = [
    {
      'letter': 'А',
      'language': 'kazakh',
      'pronunciation': 'а',
      'wordExample': {'kazakh': 'Алма', 'russian': 'Алма'},
      'imageUrl': 'assets/images/alphabet/9.jpg',
      'soundUrl': 'assets/sounds/kazakh/1.mp3',
      'order': 1
    },
    {
      'letter': 'Ә',
      'language': 'kazakh',
      'pronunciation': 'æ',
      'wordExample': {'kazakh': 'Әже', 'russian': 'Әже'},
      'imageUrl': 'assets/images/alphabet/1.jpg',
      'soundUrl': 'assets/sounds/kazakh/2.mp3',
      'order': 2
    },
    {
      'letter': 'Б',
      'language': 'kazakh',
      'pronunciation': 'б',
      'wordExample': {'kazakh': 'Бауыр', 'russian': 'Бауыр'},
      'imageUrl': 'assets/images/alphabet/10.jpg',
      'soundUrl': 'assets/sounds/kazakh/3.mp3',
      'order': 3
    },
    {
      'letter': 'В',
      'language': 'kazakh',
      'pronunciation': 'в',
      'wordExample': {'kazakh': 'Вагон', 'russian': 'Вагон'},
      'imageUrl': 'assets/images/alphabet/11.jpg',
      'soundUrl': 'assets/sounds/kazakh/4.mp3',
      'order': 4
    },
    {
      'letter': 'Г',
      'language': 'kazakh',
      'pronunciation': 'г',
      'wordExample': {'kazakh': 'Гүл', 'russian': 'Гүл'},
      'imageUrl': 'assets/images/alphabet/12.jpg',
      'soundUrl': 'assets/sounds/kazakh/5.mp3',
      'order': 5
    },
    {
      'letter': 'Ғ',
      'language': 'kazakh',
      'pronunciation': 'ғ',
      'wordExample': {'kazakh': 'Ғарыш', 'russian': 'Ғарыш'},
      'imageUrl': 'assets/images/alphabet/4.jpg',
      'soundUrl': 'assets/sounds/kazakh/6.mp3',
      'order': 6
    },
    {
      'letter': 'Д',
      'language': 'kazakh',
      'pronunciation': 'д',
      'wordExample': {'kazakh': 'Дос', 'russian': 'Дос'},
      'imageUrl': 'assets/images/alphabet/13.jpg',
      'soundUrl': 'assets/sounds/kazakh/7.mp3',
      'order': 7
    },
    {
      'letter': 'Е',
      'language': 'kazakh',
      'pronunciation': 'е',
      'wordExample': {'kazakh': 'Елік', 'russian': 'Елік'},
      'imageUrl': 'assets/images/alphabet/14.jpg',
      'soundUrl': 'assets/sounds/kazakh/8.mp3',
      'order': 8
    },
    {
      'letter': 'Ё',
      'language': 'kazakh',
      'pronunciation': 'ё',
      'wordExample': {'kazakh': 'Ёлка', 'russian': 'Ёлка'},
      'imageUrl': 'assets/images/alphabet/15.jpg',
      'soundUrl': 'assets/sounds/kazakh/9.mp3',
      'order': 9
    },
    {
      'letter': 'Ж',
      'language': 'kazakh',
      'pronunciation': 'ж',
      'wordExample': {'kazakh': 'Жол', 'russian': 'Жол'},
      'imageUrl': 'assets/images/alphabet/16.jpg',
      'soundUrl': 'assets/sounds/kazakh/10.mp3',
      'order': 10
    },
    {
      'letter': 'З',
      'language': 'kazakh',
      'pronunciation': 'з',
      'wordExample': {'kazakh': 'Зеңбірек', 'russian': 'Зеңбірек'},
      'imageUrl': 'assets/images/alphabet/17.jpg',
      'soundUrl': 'assets/sounds/kazakh/11.mp3',
      'order': 11
    },
    {
      'letter': 'И',
      'language': 'kazakh',
      'pronunciation': 'и',
      'wordExample': {'kazakh': 'Ит', 'russian': 'Ит'},
      'imageUrl': 'assets/images/alphabet/18.jpg',
      'soundUrl': 'assets/sounds/kazakh/12.mp3',
      'order': 12
    },
    {
      'letter': 'Й',
      'language': 'kazakh',
      'pronunciation': 'й',
      'wordExample': {'kazakh': 'Йод', 'russian': 'Йод'},
      'imageUrl': 'assets/images/alphabet/19.jpg',
      'soundUrl': 'assets/sounds/kazakh/13.mp3',
      'order': 13
    },
    {
      'letter': 'К',
      'language': 'kazakh',
      'pronunciation': 'к',
      'wordExample': {'kazakh': 'Кітап', 'russian': 'Кітап'},
      'imageUrl': 'assets/images/alphabet/20.jpg',
      'soundUrl': 'assets/sounds/kazakh/14.mp3',
      'order': 14
    },
    {
      'letter': 'Қ',
      'language': 'kazakh',
      'pronunciation': 'қ',
      'wordExample': {'kazakh': 'Қазақ', 'russian': 'Қазақ'},
      'imageUrl': 'assets/images/alphabet/5.jpg',
      'soundUrl': 'assets/sounds/kazakh/15.mp3',
      'order': 15
    },
    {
      'letter': 'Л',
      'language': 'kazakh',
      'pronunciation': 'л',
      'wordExample': {'kazakh': 'Лақ', 'russian': 'Лақ'},
      'imageUrl': 'assets/images/alphabet/21.jpg',
      'soundUrl': 'assets/sounds/kazakh/16.mp3',
      'order': 16
    },
    {
      'letter': 'М',
      'language': 'kazakh',
      'pronunciation': 'м',
      'wordExample': {'kazakh': 'Мектеп', 'russian': 'Мектеп'},
      'imageUrl': 'assets/images/alphabet/22.jpg',
      'soundUrl': 'assets/sounds/kazakh/17.mp3',
      'order': 17
    },
    {
      'letter': 'Н',
      'language': 'kazakh',
      'pronunciation': 'н',
      'wordExample': {'kazakh': 'Нан', 'russian': 'Нан'},
      'imageUrl': 'assets/images/alphabet/23.jpg',
      'soundUrl': 'assets/sounds/kazakh/18.mp3',
      'order': 18
    },
    {
      'letter': 'Ң',
      'language': 'kazakh',
      'pronunciation': 'ң',
      'wordExample': {'kazakh': 'Аң', 'russian': 'Аң'},
      'imageUrl': 'assets/images/alphabet/44.jpg',
      'soundUrl': 'assets/sounds/kazakh/19.mp3',
      'order': 19
    },
    {
      'letter': 'О',
      'language': 'kazakh',
      'pronunciation': 'о',
      'wordExample': {'kazakh': 'Ою', 'russian': 'Ою'},
      'imageUrl': 'assets/images/alphabet/43.jpg',
      'soundUrl': 'assets/sounds/kazakh/20.mp3',
      'order': 20
    },
    {
      'letter': 'Ө',
      'language': 'kazakh',
      'pronunciation': 'ө',
      'wordExample': {'kazakh': 'Өрмек', 'russian': 'Өрмек'},
      'imageUrl': 'assets/images/alphabet/2.jpg',
      'soundUrl': 'assets/sounds/kazakh/21.mp3',
      'order': 21
    },
    {
      'letter': 'П',
      'language': 'kazakh',
      'pronunciation': 'п',
      'wordExample': {'kazakh': 'Парта', 'russian': 'Парта'},
      'imageUrl': 'assets/images/alphabet/25.jpg',
      'soundUrl': 'assets/sounds/kazakh/22.mp3',
      'order': 22
    },
    {
      'letter': 'Р',
      'language': 'kazakh',
      'pronunciation': 'р',
      'wordExample': {'kazakh': 'Ракета', 'russian': 'Ракета'},
      'imageUrl': 'assets/images/alphabet/26.jpg',
      'soundUrl': 'assets/sounds/kazakh/23.mp3',
      'order': 23
    },
    {
      'letter': 'С',
      'language': 'kazakh',
      'pronunciation': 'с',
      'wordExample': {'kazakh': 'Сүт', 'russian': 'Сүт'},
      'imageUrl': 'assets/images/alphabet/27.jpg',
      'soundUrl': 'assets/sounds/kazakh/24.mp3',
      'order': 24
    },
    {
      'letter': 'Т',
      'language': 'kazakh',
      'pronunciation': 'т',
      'wordExample': {'kazakh': 'Тау', 'russian': 'Тау'},
      'imageUrl': 'assets/images/alphabet/28.jpg',
      'soundUrl': 'assets/sounds/kazakh/25.mp3',
      'order': 25
    },
    {
      'letter': 'У',
      'language': 'kazakh',
      'pronunciation': 'у',
      'wordExample': {'kazakh': 'Уық', 'russian': 'Уық'},
      'imageUrl': 'assets/images/alphabet/29.jpg',
      'soundUrl': 'assets/sounds/kazakh/26.mp3',
      'order': 26
    },
    {
      'letter': 'Ұ',
      'language': 'kazakh',
      'pronunciation': 'ұ',
      'wordExample': {'kazakh': 'Ұшақ', 'russian': 'Ұшақ'},
      'imageUrl': 'assets/images/alphabet/7.jpg',
      'soundUrl': 'assets/sounds/kazakh/27.mp3',
      'order': 27
    },
    {
      'letter': 'Ү',
      'language': 'kazakh',
      'pronunciation': 'ү',
      'wordExample': {'kazakh': 'Үй', 'russian': 'Үй'},
      'imageUrl': 'assets/images/alphabet/3.jpg',
      'soundUrl': 'assets/sounds/kazakh/28.mp3',
      'order': 28
    },
    {
      'letter': 'Ф',
      'language': 'kazakh',
      'pronunciation': 'ф',
      'wordExample': {'kazakh': 'Футбол', 'russian': 'Футбол'},
      'imageUrl': 'assets/images/alphabet/30.jpg',
      'soundUrl': 'assets/sounds/kazakh/29.mp3',
      'order': 29
    },
    {
      'letter': 'Х',
      'language': 'kazakh',
      'pronunciation': 'х',
      'wordExample': {'kazakh': 'Хат', 'russian': 'Хат'},
      'imageUrl': 'assets/images/alphabet/31.jpg',
      'soundUrl': 'assets/sounds/kazakh/30.mp3',
      'order': 30
    },
    {
      'letter': 'Һ',
      'language': 'kazakh',
      'pronunciation': 'һ',
      'wordExample': {'kazakh': 'Айдаһар', 'russian': 'Айдаһар'},
      'imageUrl': 'assets/images/alphabet/8.jpg',
      'soundUrl': 'assets/sounds/kazakh/31.mp3',
      'order': 31
    },
    {
      'letter': 'Ц',
      'language': 'kazakh',
      'pronunciation': 'ц',
      'wordExample': {'kazakh': 'Цирк', 'russian': 'Цирк'},
      'imageUrl': 'assets/images/alphabet/32.jpg',
      'soundUrl': 'assets/sounds/kazakh/32.mp3',
      'order': 32
    },
    {
      'letter': 'Ч',
      'language': 'kazakh',
      'pronunciation': 'ч',
      'wordExample': {'kazakh': 'Чемпион', 'russian': 'Чемпион'},
      'imageUrl': 'assets/images/alphabet/33.jpg',
      'soundUrl': 'assets/sounds/kazakh/33.mp3',
      'order': 33
    },
    {
      'letter': 'Ш',
      'language': 'kazakh',
      'pronunciation': 'ш',
      'wordExample': {'kazakh': 'Шахмат', 'russian': 'Шахмат'},
      'imageUrl': 'assets/images/alphabet/34.jpg',
      'soundUrl': 'assets/sounds/kazakh/34.mp3',
      'order': 34
    },
    {
      'letter': 'Щ',
      'language': 'kazakh',
      'pronunciation': 'щ',
      'wordExample': {'kazakh': 'Щётка', 'russian': 'Щётка'},
      'imageUrl': 'assets/images/alphabet/35.jpg',
      'soundUrl': 'assets/sounds/kazakh/35.mp3',
      'order': 35
    },
    {
      'letter': 'Ъ',
      'language': 'kazakh',
      'pronunciation': 'Айыру белгісі',
      'wordExample': {'kazakh': 'Ъ', 'russian': 'Айыру белгісі'},
      'imageUrl': 'assets/images/alphabet/36.jpg',
      'soundUrl': 'assets/sounds/kazakh/36.mp3',
      'order': 36
    },
    {
      'letter': 'Ы',
      'language': 'kazakh',
      'pronunciation': 'ы',
      'wordExample': {'kazakh': 'Ыдыс', 'russian': 'Ыдыс'},
      'imageUrl': 'assets/images/alphabet/37.jpg',
      'soundUrl': 'assets/sounds/kazakh/37.mp3',
      'order': 37
    },
    {
      'letter': 'І',
      'language': 'kazakh',
      'pronunciation': 'і',
      'wordExample': {'kazakh': 'Ірімшік', 'russian': 'Ірімшік'},
      'imageUrl': 'assets/images/alphabet/38.jpg',
      'soundUrl': 'assets/sounds/kazakh/38.mp3',
      'order': 38
    },
    {
      'letter': 'Ь',
      'language': 'kazakh',
      'pronunciation': 'Жұмсақ белгісі',
      'wordExample': {'kazakh': 'Ь', 'russian': 'Жұмсақ белгісі'},
      'imageUrl': 'assets/images/alphabet/39.jpg',
      'soundUrl': 'assets/sounds/kazakh/39.mp3',
      'order': 39
    },
    {
      'letter': 'Э',
      'language': 'kazakh',
      'pronunciation': 'э',
      'wordExample': {'kazakh': 'Экскаватор', 'russian': 'Экскаватор'},
      'imageUrl': 'assets/images/alphabet/40.jpg',
      'soundUrl': 'assets/sounds/kazakh/40.mp3',
      'order': 40
    },
    {
      'letter': 'Ю',
      'language': 'kazakh',
      'pronunciation': 'ю',
      'wordExample': {'kazakh': 'Юла', 'russian': 'Юла'},
      'imageUrl': 'assets/images/alphabet/41.jpg',
      'soundUrl': 'assets/sounds/kazakh/41.mp3',
      'order': 41
    },
    {
      'letter': 'Я',
      'language': 'kazakh',
      'pronunciation': 'я',
      'wordExample': {'kazakh': 'Яхта', 'russian': 'Яхта'},
      'imageUrl': 'assets/images/alphabet/42.jpg',
      'soundUrl': 'assets/sounds/kazakh/42.mp3',
      'order': 42
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadLetters();
  }
  
  Future<void> _loadLetters() async {
    try {
      // Файлдарды жүктеп, аудио элементтерін дайындау
      for (var letter in _kazakhAlphabetData) {
        String soundUrl = letter['soundUrl'];
        if (!_audioElements.containsKey(soundUrl)) {
          try {
            // HTML5 Audio элементін жасау
            final audio = html.AudioElement();
            audio.src = soundUrl;
            audio.preload = 'auto';
            _audioElements[soundUrl] = audio;
            print('Аудио элементі дайындалды: $soundUrl');
          } catch (e) {
            print('Аудио элементін жасау қатесі: $e');
          }
        }
      }
      
      _kazakhAlphabetData.sort((a, b) => a['order'].compareTo(b['order']));
      
      setState(() {
        _letters = _kazakhAlphabetData;
        _isLoading = false;
      });
    } catch (e) {
      print('Әріптерді жүктеу қатесі: $e');
      setState(() {
        _letters = _kazakhAlphabetData;
        _isLoading = false;
      });
    }
  }
  
  Future<void> _playSound(String soundUrl) async {
    try {
      print('HTML5 Audio арқылы ойнату: $soundUrl');
      
      // Барлық аудио элементтерін тоқтату
      _stopAllSounds();
      
      // Берілген аудио элементін табу
      final audio = _audioElements[soundUrl];
      
      if (audio != null) {
        // Аудионы қайта бастау
        audio.currentTime = 0;
        await audio.play();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Қазақша дыбыс ойнатылуда...'),
            duration: Duration(milliseconds: 800),
            backgroundColor: Colors.green,
          ),
        );
        
        // Аудио аяқталғанда қайта бастауға мүмкіндік беру
        audio.onEnded.listen((event) {
          print('Аудио аяқталды: $soundUrl');
        });
        
      } else {
        print('Аудио элементі табылмады: $soundUrl');
        _showError('Дыбыс файлы жоқ');
      }
      
    } catch (e) {
      print('HTML5 Audio ойнату қатесі: $e');
      _showError('Дыбыс ойнату қатесі');
    }
  }
  
  void _stopAllSounds() {
    for (var audio in _audioElements.values) {
      try {
        audio.pause();
        audio.currentTime = 0;
      } catch (e) {
        print('Аудио тоқтату қатесі: $e');
      }
    }
  }
  
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 1),
        backgroundColor: Colors.red,
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final language = Provider.of<LanguageProvider>(context);
    final strings = language.strings;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(strings['alphabet']!),
        actions: [
          IconButton(
            icon: Icon(Icons.stop),
            onPressed: _stopAllSounds,
            tooltip: 'Барлық дыбыстарды тоқтату',
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    strings['loading']!,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                // Телефон режимінде (ені аз болса)
                bool isMobile = constraints.maxWidth < 600;
                double screenHeight = constraints.maxHeight;
                
                // Динамическое вычисление высоты изображения
                double imageHeight = screenHeight * 0.12; // 12% от высоты экрана
                if (imageHeight > 100) imageHeight = 100; // Максимум
                if (imageHeight < 70) imageHeight = 70; // Минимум
                
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        // Қазақ әліпбиі туралы ақпарат
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Қазақ Әліпбиі',
                                style: TextStyle(
                                  fontSize: isMobile ? 24 : 28,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '42 әріптен тұрады',
                                style: TextStyle(
                                  fontSize: isMobile ? 16 : 18,
                                  color: Colors.grey[700],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Әріпке басыңыз - қазақша дыбысын тыңдаңыз',
                                style: TextStyle(
                                  fontSize: isMobile ? 13 : 14,
                                  color: Colors.grey[600],
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Әліпби карточкалары
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: isMobile ? 2 : 4, // Телефонда 2, планшетте 4
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: isMobile ? 0.7 : 0.8, // Телефонда биіктеу
                          ),
                          itemCount: _letters.length,
                          itemBuilder: (context, index) {
                            final letter = _letters[index];
                            return _buildLetterCard(letter, isMobile, imageHeight);
                          },
                        ),
                        
                        // Қосымша ақпарат
                        // Container(
                        //   margin: const EdgeInsets.only(top: 20, bottom: 30),
                        //   padding: const EdgeInsets.all(16),
                        //   decoration: BoxDecoration(
                        //     color: Colors.blue[50],
                        //     borderRadius: BorderRadius.circular(15),
                        //     border: Border.all(color: Colors.blue[200]!),
                        //   ),
                        //   child: Column(
                        //     children: [
                        //       Row(
                        //         mainAxisAlignment: MainAxisAlignment.center,
                        //         children: [
                        //           Icon(Icons.info, color: Colors.blue, size: isMobile ? 18 : 20),
                        //           const SizedBox(width: 8),
                        //           Text(
                        //             'Назар аударыңыз:',
                        //             style: TextStyle(
                        //               fontSize: isMobile ? 15 : 16,
                        //               fontWeight: FontWeight.bold,
                        //               color: Colors.blue[800],
                        //             ),
                        //           ),
                        //         ],
                        //       ),
                        //       const SizedBox(height: 12),
                        //       Text(
                        //         'Қазақ әліпбиі 42 әріптен тұрады. '
                        //         'Барлық әріптердің қазақша дыбысы бар. '
                        //         'HTML5 Audio технологиясы барлық заманауи браузерлерде жұмыс істейді.',
                        //         style: TextStyle(
                        //           fontSize: isMobile ? 13 : 14,
                        //           color: Colors.blue[700],
                        //         ),
                        //         textAlign: TextAlign.center,
                        //       ),
                        //       const SizedBox(height: 10),
                        //       ElevatedButton.icon(
                        //         icon: Icon(Icons.volume_up, size: isMobile ? 16 : 18),
                        //         label: Text(
                        //           'Барлық дыбыстарды тоқтату',
                        //           style: TextStyle(fontSize: isMobile ? 13 : 14),
                        //         ),
                        //         onPressed: _stopAllSounds,
                        //         style: ElevatedButton.styleFrom(
                        //           backgroundColor: Colors.blue,
                        //           foregroundColor: Colors.white,
                        //           minimumSize: Size(isMobile ? 120 : 140, isMobile ? 40 : 44),
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
  
  Widget _buildLetterCard(Map<String, dynamic> letter, bool isMobile, double imageHeight) {
    final language = Provider.of<LanguageProvider>(context);
    final currentLanguage = language.language;
    
    // Динамическое вычисление шрифтов
    double letterFontSize = isMobile ? 36 : 40;
    double pronunciationFontSize = isMobile ? 14 : 14;
    double wordFontSize = isMobile ? 12 : 13;
    
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: () => _playSound(letter['soundUrl']),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(10.0),
          constraints: BoxConstraints(
            minHeight: 220, // Минимальная высота для всех карточек
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Әріп
              Text(
                letter['letter'],
                style: TextStyle(
                  fontSize: letterFontSize,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
              
              // Оқылуы
              SizedBox(height: isMobile ? 6 : 4),
              if (letter['pronunciation'].isNotEmpty)
                Text(
                  '[${letter['pronunciation']}]',
                  style: TextStyle(
                    fontSize: pronunciationFontSize,
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              
              // Сурет
              const SizedBox(height: 8),
              Container(
                height: imageHeight,
                width: imageHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey[100],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 3,
                      offset: const Offset(1, 1),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: _buildImageWidget(letter['imageUrl'], letter['letter']),
                ),
              ),
              
              // Мысал сөз
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  letter['wordExample'][currentLanguage == 'kazakh' ? 'kazakh' : 'russian'],
                  style: TextStyle(
                    fontSize: wordFontSize,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              // Дыбыс батырмасы
              const SizedBox(height: 8),
              Container(
                width: isMobile ? 34 : 36,
                height: isMobile ? 34 : 36,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 2,
                      offset: const Offset(1, 1),
                    ),
                  ],
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.volume_up,
                    color: Theme.of(context).primaryColor,
                    size: isMobile ? 18 : 20,
                  ),
                  onPressed: () => _playSound(letter['soundUrl']),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildImageWidget(String imagePath, String letter) {
    // Жолды түзету - assets/ екі рет болмауы керек
    String correctedPath = imagePath;
    if (imagePath.startsWith('assets/assets/')) {
      correctedPath = imagePath.replaceFirst('assets/assets/', 'assets/');
    }
    
    return Image.asset(
      correctedPath,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        // Егер сурет жоқ болса, әріптің өзін көрсету
        return Container(
          decoration: BoxDecoration(
            color: _getLetterColor(letter),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              letter,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }
  
  // Әріпке арналған түс
  Color _getLetterColor(String letter) {
    // Әріпке арналған әртүрлі түстер
    List<Color> colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.red,
      Colors.indigo,
      Colors.brown,
    ];
    
    int index = letter.codeUnitAt(0) % colors.length;
    return colors[index];
  }
  
  @override
  void dispose() {
    _stopAllSounds();
    _audioElements.clear();
    super.dispose();
  }
}