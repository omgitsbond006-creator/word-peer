import 'package:flutter/material.dart';
import '../models/word_category.dart';
import 'game_screen.dart';

class CategoryScreen extends StatelessWidget {
  final WordCategory category;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${category.icon} ${category.name}'),
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.primaries[category.name.hashCode % Colors.primaries.length].shade400,
                Colors.primaries[category.name.hashCode % Colors.primaries.length].shade600,
              ],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.primaries[category.name.hashCode % Colors.primaries.length].shade100,
              Colors.white,
            ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: category.puzzles.length,
          itemBuilder: (context, index) {
            final puzzle = category.puzzles[index];
            return _buildPuzzleCard(context, puzzle, index + 1);
          },
        ),
      ),
    );
  }

  Widget _buildPuzzleCard(BuildContext context, WordPuzzle puzzle, int number) {
    Color difficultyColor;
    String difficultyText;
    
    switch (puzzle.difficulty) {
      case DifficultyLevel.easy:
        difficultyColor = Colors.green;
        difficultyText = 'Easy';
        break;
      case DifficultyLevel.medium:
        difficultyColor = Colors.orange;
        difficultyText = 'Medium';
        break;
      case DifficultyLevel.hard:
        difficultyColor = Colors.red;
        difficultyText = 'Hard';
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GameScreen(
                puzzle: puzzle,
                category: category,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Number badge
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.primaries[category.name.hashCode % Colors.primaries.length],
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Puzzle info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${puzzle.word.length} Letters',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      puzzle.hint,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              
              // Difficulty badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: difficultyColor.withAlpha(51),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: difficultyColor, width: 1),
                ),
                child: Text(
                  difficultyText,
                  style: TextStyle(
                    color: difficultyColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
