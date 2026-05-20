import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/word_category.dart';
import '../providers/game_provider.dart';

class GameScreen extends StatefulWidget {
  final WordPuzzle puzzle;
  final WordCategory category;

  const GameScreen({
    super.key,
    required this.puzzle,
    required this.category,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final gameProvider = Provider.of<GameProvider>(context, listen: false);
      gameProvider.startNewPuzzle(widget.puzzle);
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, gameProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('${widget.category.icon} ${widget.category.name}'),
            elevation: 0,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.primaries[widget.category.name.hashCode % Colors.primaries.length].shade400,
                    Colors.primaries[widget.category.name.hashCode % Colors.primaries.length].shade600,
                  ],
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(77),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: Colors.white, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          '${gameProvider.currentScore}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.primaries[widget.category.name.hashCode % Colors.primaries.length].shade50,
                      Colors.white,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Hints remaining
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.lightbulb, color: Colors.amber, size: 24),
                                const SizedBox(width: 8),
                                Text(
                                  'Hints: ${gameProvider.hintsRemaining}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            _buildDifficultyBadge(),
                          ],
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Hint card
                        if (gameProvider.hintRevealed)
                          Card(
                            color: Colors.amber.shade50,
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                children: [
                                  const Icon(Icons.lightbulb, color: Colors.amber),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      widget.puzzle.hint,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ).animate().fadeIn().slideY(begin: -0.2, end: 0),
                        
                        const SizedBox(height: 30),
                        
                        // Instructions
                        const Text(
                          'Tap the letters to form a word',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Scrambled letters
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: gameProvider.scrambledLetters.asMap().entries.map((entry) {
                            int index = entry.key;
                            String letter = entry.value;
                            return letter.isEmpty
                                ? const SizedBox(width: 55, height: 55)
                                : GestureDetector(
                                    onTap: () => gameProvider.addLetter(letter, index),
                                    child: Container(
                                      width: 55,
                                      height: 55,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.primaries[widget.category.name.hashCode % Colors.primaries.length].shade300,
                                            Colors.primaries[widget.category.name.hashCode % Colors.primaries.length].shade500,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withAlpha(51),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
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
                                    ).animate().scale(delay: Duration(milliseconds: index * 50)),
                                  );
                          }).toList(),
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Answer display
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.primaries[widget.category.name.hashCode % Colors.primaries.length],
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(26),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              gameProvider.userAnswer.isEmpty
                                  ? 'Your Answer'
                                  : gameProvider.userAnswer,
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: gameProvider.userAnswer.isEmpty
                                    ? Colors.grey.shade400
                                    : Colors.black,
                                letterSpacing: 4,
                              ),
                            ),
                          ),
                        ),
                        
                        const Spacer(),
                        
                        // Action buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildActionButton(
                              icon: Icons.lightbulb_outline,
                              label: 'Hint',
                              color: Colors.amber,
                              onPressed: gameProvider.hintsRemaining > 0 && !gameProvider.hintRevealed
                                  ? () => gameProvider.useHint()
                                  : null,
                            ),
                            _buildActionButton(
                              icon: Icons.backspace_outlined,
                              label: 'Delete',
                              color: Colors.orange,
                              onPressed: gameProvider.userAnswer.isNotEmpty
                                  ? () => gameProvider.removeLetter()
                                  : null,
                            ),
                            _buildActionButton(
                              icon: Icons.refresh,
                              label: 'Clear',
                              color: Colors.blue,
                              onPressed: () => gameProvider.clearAnswer(),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Submit button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: gameProvider.userAnswer.length == widget.puzzle.word.length
                                ? () => _checkAnswer(gameProvider)
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.primaries[widget.category.name.hashCode % Colors.primaries.length],
                              disabledBackgroundColor: Colors.grey.shade300,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                            ),
                            child: const Text(
                              'SUBMIT',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Confetti
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirectionality: BlastDirectionality.explosive,
                  particleDrag: 0.05,
                  emissionFrequency: 0.05,
                  numberOfParticles: 50,
                  gravity: 0.1,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDifficultyBadge() {
    Color color;
    String text;
    
    switch (widget.puzzle.difficulty) {
      case DifficultyLevel.easy:
        color = Colors.green;
        text = 'Easy';
        break;
      case DifficultyLevel.medium:
        color = Colors.orange;
        text = 'Medium';
        break;
      case DifficultyLevel.hard:
        color = Colors.red;
        text = 'Hard';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withAlpha(51),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 2),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback? onPressed,
  }) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: onPressed != null
                ? [
                    BoxShadow(
                      color: color.withAlpha(77),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: IconButton(
            onPressed: onPressed,
            icon: Icon(icon),
            iconSize: 32,
            color: onPressed != null ? color : Colors.grey.shade400,
            style: IconButton.styleFrom(
              backgroundColor: onPressed != null
                  ? color.withAlpha(51)
                  : Colors.grey.shade200,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: onPressed != null ? Colors.black87 : Colors.grey.shade400,
          ),
        ),
      ],
    );
  }

  void _checkAnswer(GameProvider gameProvider) {
    bool isCorrect = gameProvider.checkAnswer();
    
    if (isCorrect) {
      _confettiController.play();
      _showResultDialog(true, gameProvider);
    } else {
      _showResultDialog(false, gameProvider);
    }
  }

  void _showResultDialog(bool isCorrect, GameProvider gameProvider) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Text(
              isCorrect ? '🎉' : '😔',
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(width: 12),
            Text(
              isCorrect ? 'Correct!' : 'Wrong Answer',
              style: TextStyle(
                color: isCorrect ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isCorrect
                  ? 'Great job! The word was ${widget.puzzle.word}'
                  : 'The correct word was ${widget.puzzle.word}',
              style: const TextStyle(fontSize: 16),
            ),
            if (isCorrect) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Points Earned:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          '+${_getPoints()}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Back to Category'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              gameProvider.startNewPuzzle(widget.puzzle);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.primaries[widget.category.name.hashCode % Colors.primaries.length],
            ),
            child: const Text(
              'Try Again',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  int _getPoints() {
    int points = 0;
    switch (widget.puzzle.difficulty) {
      case DifficultyLevel.easy:
        points = 10;
        break;
      case DifficultyLevel.medium:
        points = 20;
        break;
      case DifficultyLevel.hard:
        points = 30;
        break;
    }
    
    final gameProvider = Provider.of<GameProvider>(context, listen: false);
    if (!gameProvider.hintRevealed) {
      points += 10;
    }
    
    return points;
  }
}
