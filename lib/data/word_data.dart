import '../models/word_category.dart';

class WordData {
  static List<WordCategory> getCategories() {
    return [
      WordCategory(
        name: 'Animals',
        icon: '🦁',
        puzzles: [
          WordPuzzle(word: 'ELEPHANT', hint: 'Largest land animal', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'GIRAFFE', hint: 'Tallest animal with long neck', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'PENGUIN', hint: 'Flightless bird from Antarctica', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'DOLPHIN', hint: 'Intelligent marine mammal', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'CHEETAH', hint: 'Fastest land animal', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'KANGAROO', hint: 'Australian hopping marsupial', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'RHINOCEROS', hint: 'Large animal with horn', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'BUTTERFLY', hint: 'Colorful flying insect', difficulty: DifficultyLevel.hard),
        ],
      ),
      WordCategory(
        name: 'Technology',
        icon: '💻',
        puzzles: [
          WordPuzzle(word: 'COMPUTER', hint: 'Electronic device for processing data', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'INTERNET', hint: 'Global network of computers', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'SOFTWARE', hint: 'Programs and applications', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'KEYBOARD', hint: 'Input device with keys', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'ALGORITHM', hint: 'Step-by-step procedure', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'BLOCKCHAIN', hint: 'Distributed ledger technology', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'ARTIFICIAL', hint: 'Not natural, man-made', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'DATABASE', hint: 'Organized collection of data', difficulty: DifficultyLevel.medium),
        ],
      ),
      WordCategory(
        name: 'Food',
        icon: '🍕',
        puzzles: [
          WordPuzzle(word: 'PIZZA', hint: 'Italian dish with cheese', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'BURGER', hint: 'Sandwich with patty', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'CHOCOLATE', hint: 'Sweet brown treat', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'SPAGHETTI', hint: 'Long Italian pasta', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'SANDWICH', hint: 'Food between bread slices', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'CROISSANT', hint: 'French crescent pastry', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'CAPPUCCINO', hint: 'Italian coffee drink', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'QUESADILLA', hint: 'Mexican tortilla dish', difficulty: DifficultyLevel.hard),
        ],
      ),
      WordCategory(
        name: 'Sports',
        icon: '⚽',
        puzzles: [
          WordPuzzle(word: 'SOCCER', hint: 'Football game', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'TENNIS', hint: 'Racket sport', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'BASKETBALL', hint: 'Hoop shooting game', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'SWIMMING', hint: 'Water sport', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'VOLLEYBALL', hint: 'Net ball game', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'BADMINTON', hint: 'Shuttlecock sport', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'GYMNASTICS', hint: 'Acrobatic sport', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'SKATEBOARD', hint: 'Board with wheels', difficulty: DifficultyLevel.hard),
        ],
      ),
      WordCategory(
        name: 'Countries',
        icon: '🌍',
        puzzles: [
          WordPuzzle(word: 'FRANCE', hint: 'Country of Eiffel Tower', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'JAPAN', hint: 'Land of rising sun', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'BRAZIL', hint: 'Largest South American country', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'AUSTRALIA', hint: 'Island continent', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'GERMANY', hint: 'European country, Berlin', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'SWITZERLAND', hint: 'Alpine country, neutral', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'NETHERLANDS', hint: 'Country of windmills', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'ARGENTINA', hint: 'Tango country', difficulty: DifficultyLevel.hard),
        ],
      ),
      WordCategory(
        name: 'Science',
        icon: '🔬',
        puzzles: [
          WordPuzzle(word: 'GRAVITY', hint: 'Force pulling objects down', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'OXYGEN', hint: 'Gas we breathe', difficulty: DifficultyLevel.easy),
          WordPuzzle(word: 'MOLECULE', hint: 'Group of atoms', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'ELECTRON', hint: 'Negative particle', difficulty: DifficultyLevel.medium),
          WordPuzzle(word: 'PHOTOSYNTHESIS', hint: 'Plant food making process', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'CHROMOSOME', hint: 'DNA structure', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'ECOSYSTEM', hint: 'Biological community', difficulty: DifficultyLevel.hard),
          WordPuzzle(word: 'VELOCITY', hint: 'Speed with direction', difficulty: DifficultyLevel.medium),
        ],
      ),
    ];
  }
}
