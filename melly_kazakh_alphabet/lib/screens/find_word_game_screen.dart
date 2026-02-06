import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/language_provider.dart';
import '../game_components/game_base.dart';
import 'dart:async'; // Для Timer

class FindWordGameScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  
  const FindWordGameScreen({Key? key, required this.game}) : super(key: key);
  
  @override
  _FindWordGameScreenState createState() => _FindWordGameScreenState();
}

class _FindWordGameScreenState extends State<FindWordGameScreen> {
  List<List<String>> _grid = [];
  List<String> _wordsToFind = [];
  List<String> _foundWords = [];
  List<List<bool>> _selectedCells = [];
  Offset? _startSelection;
  Offset? _endSelection;
  int _score = 0;
  late Timer _timer;
  int _timeLeft = 300;
  bool _gameWon = false;
  final int _gridSize = 10;
  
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
    // Казахские слова для поиска
    _wordsToFind = [
      'АЛМА', 'ҮЙ', 'КІТАП', 'СУ', 'АДАМ',
      'ҚАЛА', 'ӘКЕ', 'ҚЫЗ', 'БАЛА', 'МЕКТЕП'
    ];
    
    _generateGrid();
    _foundWords = [];
    _score = 0;
    _timeLeft = 300;
    _gameWon = false;
  }
  
  void _generateGrid() {
    final random = Random();
    _grid = List.generate(_gridSize, (_) => List.filled(_gridSize, ''));
    _selectedCells = List.generate(_gridSize, (_) => List.filled(_gridSize, false));
    
    // Заполняем сетку случайными буквами
    final kazakhLetters = 'АӘБВГҒДЕЁЖЗИЙКҚЛМНҢОӨПРСТУҰҮФХҺЦЧШЩЪЫІЬЭЮЯ';
    
    for (int i = 0; i < _gridSize; i++) {
      for (int j = 0; j < _gridSize; j++) {
        _grid[i][j] = kazakhLetters[random.nextInt(kazakhLetters.length)];
      }
    }
    
    // Размещаем слова в сетке
    for (String word in _wordsToFind) {
      bool placed = false;
      int attempts = 0;
      
      while (!placed && attempts < 100) {
        final direction = random.nextBool() ? 'horizontal' : 'vertical';
        final row = random.nextInt(_gridSize);
        final col = random.nextInt(_gridSize);
        
        if (_canPlaceWord(word, row, col, direction)) {
          _placeWord(word, row, col, direction);
          placed = true;
        }
        attempts++;
      }
    }
  }
  
  bool _canPlaceWord(String word, int row, int col, String direction) {
    if (direction == 'horizontal') {
      if (col + word.length > _gridSize) return false;
      for (int i = 0; i < word.length; i++) {
        final cell = _grid[row][col + i];
        if (cell != '' && cell != word[i]) return false;
      }
    } else { // vertical
      if (row + word.length > _gridSize) return false;
      for (int i = 0; i < word.length; i++) {
        final cell = _grid[row + i][col];
        if (cell != '' && cell != word[i]) return false;
      }
    }
    return true;
  }
  
  void _placeWord(String word, int row, int col, String direction) {
    if (direction == 'horizontal') {
      for (int i = 0; i < word.length; i++) {
        _grid[row][col + i] = word[i];
      }
    } else {
      for (int i = 0; i < word.length; i++) {
        _grid[row + i][col] = word[i];
      }
    }
  }
  
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_gameWon) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && !_gameWon) {
        _gameOver();
      }
    });
  }
  
  void _onStartSelection(int row, int col) {
    if (_gameWon) return;
    
    setState(() {
      _startSelection = Offset(col.toDouble(), row.toDouble());
      _endSelection = Offset(col.toDouble(), row.toDouble());
      _clearSelection();
    });
  }
  
  void _updateSelection(int row, int col) {
    if (_startSelection == null || _gameWon) return;
    
    setState(() {
      _endSelection = Offset(col.toDouble(), row.toDouble());
      _clearSelection();
      _highlightSelection();
    });
  }
  
  void _onEndSelection() {
    if (_startSelection == null || _endSelection == null || _gameWon) return;
    
    final selectedWord = _getSelectedWord();
    if (selectedWord.isNotEmpty && _wordsToFind.contains(selectedWord) && !_foundWords.contains(selectedWord)) {
      setState(() {
        _foundWords.add(selectedWord);
        _score += selectedWord.length * 25;
      });
      
      if (_foundWords.length == _wordsToFind.length) {
        _gameWon = true;
        _timer.cancel();
        _score += 200; // Бонус за победу
      }
    } else {
      setState(() {
        _clearSelection();
      });
    }
    
    setState(() {
      _startSelection = null;
      _endSelection = null;
    });
  }
  
  String _getSelectedWord() {
    if (_startSelection == null || _endSelection == null) return '';
    
    final startRow = _startSelection!.dy.toInt();
    final startCol = _startSelection!.dx.toInt();
    final endRow = _endSelection!.dy.toInt();
    final endCol = _endSelection!.dx.toInt();
    
    // Определяем направление
    if (startRow == endRow) {
      // Горизонтально
      final start = min(startCol, endCol);
      final end = max(startCol, endCol);
      final word = List.generate(end - start + 1, (i) => _grid[startRow][start + i]).join();
      return startCol < endCol ? word : word.split('').reversed.join();
    } else if (startCol == endCol) {
      // Вертикально
      final start = min(startRow, endRow);
      final end = max(startRow, endRow);
      final word = List.generate(end - start + 1, (i) => _grid[start + i][startCol]).join();
      return startRow < endRow ? word : word.split('').reversed.join();
    }
    
    return '';
  }
  
  void _highlightSelection() {
    if (_startSelection == null || _endSelection == null) return;
    
    final startRow = _startSelection!.dy.toInt();
    final startCol = _startSelection!.dx.toInt();
    final endRow = _endSelection!.dy.toInt();
    final endCol = _endSelection!.dx.toInt();
    
    if (startRow == endRow) {
      final start = min(startCol, endCol);
      final end = max(startCol, endCol);
      for (int i = start; i <= end; i++) {
        _selectedCells[startRow][i] = true;
      }
    } else if (startCol == endCol) {
      final start = min(startRow, endRow);
      final end = max(startRow, endRow);
      for (int i = start; i <= end; i++) {
        _selectedCells[i][startCol] = true;
      }
    }
  }
  
  void _clearSelection() {
    for (int i = 0; i < _gridSize; i++) {
      for (int j = 0; j < _gridSize; j++) {
        _selectedCells[i][j] = false;
      }
    }
  }
  
  void _gameOver() {
    _timer.cancel();
    // Можно добавить сообщение о конце игры
  }
  
  void _restartGame() {
    _timer.cancel();
    _initializeGame();
    _startTimer();
  }
  
  Widget _buildGridCell(int row, int col) {
    final letter = _grid[row][col];
    final isSelected = _selectedCells[row][col];
    final isFound = _isCellInFoundWord(row, col);
    final color = Color(widget.game['color']);
    
    return GestureDetector(
      onTapDown: (_) => _onStartSelection(row, col),
      onPanUpdate: (details) {
        final cellSize = 35.0;
        final localRow = (details.localPosition.dy ~/ cellSize).clamp(0, _gridSize - 1);
        final localCol = (details.localPosition.dx ~/ cellSize).clamp(0, _gridSize - 1);
        _updateSelection(localRow, localCol);
      },
      onPanEnd: (_) => _onEndSelection(),
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: isFound
              ? Colors.green.withOpacity(0.3)
              : isSelected
                  ? color.withOpacity(0.3)
                  : Colors.white,
          border: Border.all(
            color: isFound ? Colors.green : Colors.grey[300]!,
            width: isFound ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: Text(
            letter,
            style: TextStyle(
              fontSize: 18,
              fontWeight: isFound ? FontWeight.bold : FontWeight.normal,
              color: isFound ? Colors.green : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
  
  bool _isCellInFoundWord(int row, int col) {
    for (String word in _foundWords) {
      for (int i = 0; i < word.length; i++) {
        // Проверяем все возможные позиции слова
        for (int r = 0; r <= _gridSize - word.length; r++) {
          for (int c = 0; c <= _gridSize - word.length; c++) {
            // Горизонтально
            bool horizontalMatch = true;
            for (int k = 0; k < word.length; k++) {
              if (_grid[r][c + k] != word[k]) {
                horizontalMatch = false;
                break;
              }
            }
            if (horizontalMatch && r == row && c <= col && col < c + word.length) {
              return true;
            }
            
            // Вертикально
            bool verticalMatch = true;
            for (int k = 0; k < word.length; k++) {
              if (_grid[r + k][c] != word[k]) {
                verticalMatch = false;
                break;
              }
            }
            if (verticalMatch && c == col && r <= row && row < r + word.length) {
              return true;
            }
          }
        }
      }
    }
    return false;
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
                  color: _timeLeft > 180 ? Colors.green : Colors.red,
                ),
                _buildStatItem(
                  icon: Icons.score,
                  label: 'Балл',
                  value: '$_score',
                  color: Colors.green,
                ),
                _buildStatItem(
                  icon: Icons.search,
                  label: 'Табылды',
                  value: '${_foundWords.length}/${_wordsToFind.length}',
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
                                ? 'Төмендегі тізімдегі сөздерді табыңыз (көлденең немесе тік)'
                                : 'Найдите слова из списка ниже (горизонтально или вертикально)',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue[800],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Список слов для поиска
                  Wrap(
                    spacing: 10,
                    runSpacing: 5,
                    alignment: WrapAlignment.center,
                    children: _wordsToFind.map((word) {
                      final isFound = _foundWords.contains(word);
                      return Chip(
                        label: Text(
                          word,
                          style: TextStyle(
                            fontSize: 16,
                            color: isFound ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        backgroundColor: isFound ? Colors.green : Colors.grey[200],
                        side: BorderSide(color: isFound ? Colors.green : Colors.grey[300]!),
                      );
                    }).toList(),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Сетка
                  Expanded(
                    child: SingleChildScrollView(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          children: List.generate(_gridSize, (row) {
                            return Row(
                              children: List.generate(_gridSize, (col) {
                                return _buildGridCell(row, col);
                              }),
                            );
                          }),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          if (_gameWon)
            Container(
              padding: EdgeInsets.all(20),
              color: Colors.green.withOpacity(0.1),
              child: Column(
                children: [
                  Icon(Icons.celebration, size: 50, color: Colors.green),
                  SizedBox(height: 10),
                  Text(
                    isKazakh ? 'Барлық сөздер табылды!' : 'Все слова найдены!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 10),
                  GameButton(
                    onPressed: _restartGame,
                    text: isKazakh ? 'Қайта ойнау' : 'Играть снова',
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
                  ? 'Сөзді табу үшін басып, сырғытыңыз'
                  : 'Нажмите и перетащите, чтобы найти слово',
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