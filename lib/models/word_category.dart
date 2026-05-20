class WordCategory {
  final String name;
  final String icon;
  final List<WordPuzzle> puzzles;

  WordCategory({
    required this.name,
    required this.icon,
    required this.puzzles,
  });
}

class WordPuzzle {
  final String word;
  final String hint;
  final DifficultyLevel difficulty;

  WordPuzzle({
    required this.word,
    required this.hint,
    required this.difficulty,
  });
}

enum DifficultyLevel {
  easy,
  medium,
  hard,
}

class GameStats {
  final int totalGames;
  final int gamesWon;
  final int currentStreak;
  final int bestStreak;
  final int totalHintsUsed;
  final int totalScore;

  GameStats({
    this.totalGames = 0,
    this.gamesWon = 0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.totalHintsUsed = 0,
    this.totalScore = 0,
  });

  GameStats copyWith({
    int? totalGames,
    int? gamesWon,
    int? currentStreak,
    int? bestStreak,
    int? totalHintsUsed,
    int? totalScore,
  }) {
    return GameStats(
      totalGames: totalGames ?? this.totalGames,
      gamesWon: gamesWon ?? this.gamesWon,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      totalHintsUsed: totalHintsUsed ?? this.totalHintsUsed,
      totalScore: totalScore ?? this.totalScore,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalGames': totalGames,
      'gamesWon': gamesWon,
      'currentStreak': currentStreak,
      'bestStreak': bestStreak,
      'totalHintsUsed': totalHintsUsed,
      'totalScore': totalScore,
    };
  }

  factory GameStats.fromJson(Map<String, dynamic> json) {
    return GameStats(
      totalGames: json['totalGames'] ?? 0,
      gamesWon: json['gamesWon'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      bestStreak: json['bestStreak'] ?? 0,
      totalHintsUsed: json['totalHintsUsed'] ?? 0,
      totalScore: json['totalScore'] ?? 0,
    );
  }
}
