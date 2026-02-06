import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class MemoryGame extends StatefulWidget {
  final List<dynamic> cards;
  final Function(int score, int timeSpent) onGameComplete;
  
  const MemoryGame({
    Key? key,
    required this.cards,
    required this.onGameComplete,
  }) : super(key: key);
  
  @override
  _MemoryGameState createState() => _MemoryGameState();
}

class _MemoryGameState extends State<MemoryGame> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  List<bool> _revealed = [];
  List<int> _selectedIndices = [];
  int _matches = 0;
  int _moves = 0;
  int _score = 0;
  DateTime? _startTime;
  bool _gameComplete = false;
  
  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _revealed = List.filled(widget.cards.length, false);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Жад ойыны'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetGame,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStats(),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: widget.cards.length,
              itemBuilder: (context, index) {
                return _buildCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[100],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Қозғалыс', '$_moves'),
          _buildStatItem('Сәйкестік', '$_matches'),
          _buildStatItem('Ұпай', '$_score'),
          _buildStatItem(
            'Уақыт',
            _startTime != null
                ? '${DateTime.now().difference(_startTime!).inSeconds} сек'
                : '0 сек'
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
  
  Widget _buildCard(int index) {
    final card = widget.cards[index];
    final isRevealed = _revealed[index];
    final isSelected = _selectedIndices.contains(index);
    
    return GestureDetector(
      onTap: () => _handleCardTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isRevealed || isSelected ? Colors.white : Colors.blue,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: isRevealed || isSelected
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      card['letter'],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      card['word'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                )
              : const Icon(
                  Icons.question_mark,
                  color: Colors.white,
                  size: 30,
                ),
        ),
      ),
    );
  }
  
  void _handleCardTap(int index) {
    if (_gameComplete || 
        _revealed[index] || 
        _selectedIndices.contains(index) ||
        _selectedIndices.length >= 2) {
      return;
    }
    
    setState(() {
      _selectedIndices.add(index);
      _moves++;
    });
    
    _audioPlayer.play(AssetSource('sounds/flip.mp3'));
    
    if (_selectedIndices.length == 2) {
      _checkForMatch();
    }
  }
  
  void _checkForMatch() {
    final firstIndex = _selectedIndices[0];
    final secondIndex = _selectedIndices[1];
    final firstCard = widget.cards[firstIndex];
    final secondCard = widget.cards[secondIndex];
    
    Future.delayed(const Duration(milliseconds: 1000), () {
      setState(() {
        if (firstCard['letter'] == secondCard['letter']) {
          _revealed[firstIndex] = true;
          _revealed[secondIndex] = true;
          _matches++;
          _score += 50;
          _audioPlayer.play(AssetSource('sounds/correct.mp3'));
        } else {
          _score = _score > 10 ? _score - 10 : 0;
          _audioPlayer.play(AssetSource('sounds/wrong.mp3'));
        }
        
        _selectedIndices.clear();
        
        // Проверяем завершение игры
        if (_matches == widget.cards.length ~/ 2) {
          _gameComplete = true;
          _endGame();
        }
      });
    });
  }
  
  void _endGame() {
    final timeSpent = DateTime.now().difference(_startTime!).inSeconds;
    final bonus = (100 - timeSpent).clamp(0, 50);
    final totalScore = _score + bonus;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Ойын аяқталды!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Қозғалыс: $_moves'),
            Text('Уақыт: $timeSpent сек'),
            Text('Негізгі ұпай: $_score'),
            Text('Бонустық ұпай: $bonus'),
            const SizedBox(height: 10),
            Text(
              'Жалпы ұпай: $totalScore',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onGameComplete(totalScore, timeSpent);
              Navigator.pop(context);
            },
            child: const Text('Тамам'),
          ),
        ],
      ),
    );
  }
  
  void _resetGame() {
    setState(() {
      _revealed = List.filled(widget.cards.length, false);
      _selectedIndices.clear();
      _matches = 0;
      _moves = 0;
      _score = 0;
      _startTime = DateTime.now();
      _gameComplete = false;
    });
  }
  
  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}