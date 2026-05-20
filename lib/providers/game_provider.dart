import 'dart:math';
import 'package:flutter/material.dart';
import '../models/word_category.dart';
import '../services/storage_service.dart';

class GameProvider with ChangeNotifier {
  final StorageService _storage = StorageService();
  
  GameStats _stats = GameStats();
  bool _soundEnabled = true;
  bool _darkTheme = false;
  
  WordPuzzle? _currentPuzzle;
  List<String> _scrambledLetters = [];
  String _userAnswer = '';
  int _hintsRemaining = 3;
  int _currentScore = 0;
  bool _hintRevealed = false;
  
  GameStats get stats => _stats;
  bool get soundEnabled => _soundEnabled;
  bool get darkTheme => _darkTheme;
  WordPuzzle? get currentPuzzle => _currentPuzzle;
  List<String> get scrambledLetters => _scrambledLetters;
  String get userAnswer => _userAnswer;
  int get hintsRemaining => _hintsRemaining;
  int get currentScore => _currentScore;
  bool get hintRevealed => _hintRevealed;
  
  GameProvider() {
    _loadSettings();
  }
  
  Future<void> _loadSettings() async {
    _stats = await _storage.loadStats();
    _soundEnabled = await _storage.getSoundEnabled();
    _darkTheme = await _storage.getDarkTheme();
    notifyListeners();
  }
  
  void startNewPuzzle(WordPuzzle puzzle) {
    _currentPuzzle = puzzle;
    _userAnswer = '';
    _hintRevealed = false;
    
    // Scramble letters
    List<String> letters = puzzle.word.split('');
    letters.shuffle(Random());
    
    // Ensure it's actually scrambled
    int attempts = 0;
    while (letters.join() == puzzle.word && letters.length > 1 && attempts < 10) {
      letters.shuffle(Random());
      attempts++;
    }
    
    _scrambledLetters = letters;
    notifyListeners();
  }
  
  void addLetter(String letter, int index) {
    _userAnswer += letter;
    _scrambledLetters[index] = '';
    notifyListeners();
  }
  
  void removeLetter() {
    if (_userAnswer.isEmpty) return;
    
    String lastLetter = _userAnswer[_userAnswer.length - 1];
    _userAnswer = _userAnswer.substring(0, _userAnswer.length - 1);
    
    // Put letter back
    for (int i = 0; i < _scrambledLetters.length; i++) {
      if (_scrambledLetters[i].isEmpty) {
        _scrambledLetters[i] = lastLetter;
        break;
      }
    }
    notifyListeners();
  }
  
  void clearAnswer() {
    if (_currentPuzzle == null) return;
    
    _userAnswer = '';
    _scrambledLetters = _currentPuzzle!.word.split('');
    _scrambledLetters.shuffle(Random());
    notifyListeners();
  }
  
  bool checkAnswer() {
    if (_currentPuzzle == null) return false;
    
    bool isCorrect = _userAnswer == _currentPuzzle!.word;
    
    // Calculate score
    int points = 0;
    if (isCorrect) {
      switch (_currentPuzzle!.difficulty) {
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
      
      // Bonus for not using hints
      if (!_hintRevealed) {
        points += 10;
      }
      
      _currentScore += points;
    }
    
    // Update stats
    _updateStats(isCorrect);
    
    return isCorrect;
  }
  
  void _updateStats(bool won) {
    _stats = _stats.copyWith(
      totalGames: _stats.totalGames + 1,
      gamesWon: won ? _stats.gamesWon + 1 : _stats.gamesWon,
      currentStreak: won ? _stats.currentStreak + 1 : 0,
      bestStreak: won && _stats.currentStreak + 1 > _stats.bestStreak
          ? _stats.currentStreak + 1
          : _stats.bestStreak,
      totalScore: _stats.totalScore + _currentScore,
    );
    
    _storage.saveStats(_stats);
    notifyListeners();
  }
  
  void useHint() {
    if (_hintsRemaining > 0 && !_hintRevealed) {
      _hintsRemaining--;
      _hintRevealed = true;
      _stats = _stats.copyWith(totalHintsUsed: _stats.totalHintsUsed + 1);
      _storage.saveStats(_stats);
      notifyListeners();
    }
  }
  
  void resetHints() {
    _hintsRemaining = 3;
    _hintRevealed = false;
    notifyListeners();
  }
  
  void resetScore() {
    _currentScore = 0;
    notifyListeners();
  }
  
  Future<void> toggleSound() async {
    _soundEnabled = !_soundEnabled;
    await _storage.setSoundEnabled(_soundEnabled);
    notifyListeners();
  }
  
  Future<void> toggleTheme() async {
    _darkTheme = !_darkTheme;
    await _storage.setDarkTheme(_darkTheme);
    notifyListeners();
  }
  
  Future<void> resetStats() async {
    _stats = GameStats();
    await _storage.clearStats();
    notifyListeners();
  }
}
