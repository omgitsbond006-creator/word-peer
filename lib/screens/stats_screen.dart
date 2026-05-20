import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, gameProvider, child) {
        final stats = gameProvider.stats;
        final winRate = stats.totalGames > 0
            ? ((stats.gamesWon / stats.totalGames) * 100).toStringAsFixed(1)
            : '0.0';

        return Scaffold(
          appBar: AppBar(
            title: const Text('Statistics'),
            elevation: 0,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple.shade400, Colors.blue.shade400],
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  _showResetDialog(context, gameProvider);
                },
                tooltip: 'Reset Stats',
              ),
            ],
          ),
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.purple.shade50, Colors.white],
              ),
            ),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Win Rate Card
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [Colors.purple.shade400, Colors.blue.shade400],
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Win Rate',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '$winRate%',
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${stats.gamesWon} wins out of ${stats.totalGames} games',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Stats Grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.3,
                  children: [
                    _buildStatCard(
                      'Total Games',
                      '${stats.totalGames}',
                      Icons.games,
                      Colors.blue,
                    ),
                    _buildStatCard(
                      'Games Won',
                      '${stats.gamesWon}',
                      Icons.emoji_events,
                      Colors.amber,
                    ),
                    _buildStatCard(
                      'Current Streak',
                      '${stats.currentStreak}',
                      Icons.local_fire_department,
                      Colors.orange,
                    ),
                    _buildStatCard(
                      'Best Streak',
                      '${stats.bestStreak}',
                      Icons.military_tech,
                      Colors.purple,
                    ),
                    _buildStatCard(
                      'Total Score',
                      '${stats.totalScore}',
                      Icons.star,
                      Colors.green,
                    ),
                    _buildStatCard(
                      'Hints Used',
                      '${stats.totalHintsUsed}',
                      Icons.lightbulb,
                      Colors.teal,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Achievements Section
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '🏆 Achievements',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildAchievement(
                          'First Win',
                          'Win your first game',
                          stats.gamesWon >= 1,
                        ),
                        _buildAchievement(
                          'Winning Streak',
                          'Win 5 games in a row',
                          stats.bestStreak >= 5,
                        ),
                        _buildAchievement(
                          'Century Club',
                          'Play 100 games',
                          stats.totalGames >= 100,
                        ),
                        _buildAchievement(
                          'Master Player',
                          'Win 50 games',
                          stats.gamesWon >= 50,
                        ),
                        _buildAchievement(
                          'Score Master',
                          'Reach 1000 total points',
                          stats.totalScore >= 1000,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withAlpha(178),
              color,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 36),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievement(String title, String description, bool unlocked) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: unlocked ? Colors.amber : Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
            child: Icon(
              unlocked ? Icons.check_circle : Icons.lock,
              color: unlocked ? Colors.white : Colors.grey.shade500,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: unlocked ? Colors.black : Colors.grey.shade600,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: unlocked ? Colors.grey.shade700 : Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showResetDialog(BuildContext context, GameProvider gameProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Reset Statistics?'),
        content: const Text(
          'This will permanently delete all your game statistics and achievements. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              gameProvider.resetStats();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Statistics reset successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text(
              'Reset',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
