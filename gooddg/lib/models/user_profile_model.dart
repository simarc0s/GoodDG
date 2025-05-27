import 'package:hive/hive.dart';
import 'achievement_model.dart';

part 'user_profile_model.g.dart';

@HiveType(typeId: 2)
class UserProfile extends HiveObject {
  @HiveField(0)
  final String githubId;

  @HiveField(1)
  final String username;

  @HiveField(2)
  final String? name;

  @HiveField(3)
  final String? avatarUrl;

  @HiveField(4)
  int highestLevel;

  @HiveField(5)
  Map<String, int> quizScores;

  @HiveField(6)
  DateTime lastDailyQuizDate;

  @HiveField(7)
  int totalPoints;

  @HiveField(8)
  Map<String, bool> achievements;

  UserProfile({
    required this.githubId,
    required this.username,
    this.name,
    this.avatarUrl,
    this.highestLevel = 1,
    Map<String, int>? quizScores,
    DateTime? lastDailyQuizDate,
    this.totalPoints = 0,
    Map<String, bool>? achievements,
  }) : 
    this.quizScores = quizScores ?? {},
    this.lastDailyQuizDate = lastDailyQuizDate ?? DateTime.now(),
    this.achievements = achievements ?? {};

  bool canTakeDailyQuiz() {
    return true; // Allow quiz to be taken multiple times
  }

  void addQuizScore(String quizId, int score) {
    // Only update total points if it's a level quiz (not a daily quiz)
    if (!quizId.startsWith('daily_quiz')) {
      if (quizScores.containsKey(quizId)) {
        totalPoints -= quizScores[quizId]!;
      }
      totalPoints += score;
    }
    
    quizScores[quizId] = score;
    checkAchievements();
    save();
  }

  void updateHighestLevel(int level) {
    if (level > highestLevel) {
      highestLevel = level;
      save();
    }
  }

  void completeDailyQuiz() {
    lastDailyQuizDate = DateTime.now();
    save();
  }

  void checkAchievements() {
    // Only check point-based achievements for level quizzes
    int levelPoints = 0;
    for (var entry in quizScores.entries) {
      if (!entry.key.startsWith('daily_quiz')) {
        levelPoints += entry.value;
      }
    }

    if (levelPoints >= 25 && !achievements.containsKey('points_25')) {
      achievements['points_25'] = true;
    }
    if (levelPoints >= 50 && !achievements.containsKey('points_50')) {
      achievements['points_50'] = true;
    }
    if (levelPoints >= 100 && !achievements.containsKey('points_100')) {
      achievements['points_100'] = true;
    }

    if (highestLevel >= 5 && !achievements.containsKey('level_5')) {
      achievements['level_5'] = true;
    }
    if (highestLevel >= 10 && !achievements.containsKey('level_10')) {
      achievements['level_10'] = true;
    }

    // Only count perfect scores from level quizzes
    int perfectScores = quizScores.entries
        .where((entry) => !entry.key.startsWith('daily_quiz') && entry.value == 3)
        .length;
    if (perfectScores >= 3 && !achievements.containsKey('perfect_3')) {
      achievements['perfect_3'] = true;
    }
    if (perfectScores >= 5 && !achievements.containsKey('perfect_5')) {
      achievements['perfect_5'] = true;
    }
  }

  int getTotalPoints() {
    // Calculate total points only from level quizzes
    int total = 0;
    for (var entry in quizScores.entries) {
      if (!entry.key.startsWith('daily_quiz')) {
        total += entry.value;
      }
    }
    return total;
  }

  List<Achievement> getAchievements() {
    return [
      if (achievements['points_25'] == true)
        Achievement(
          title: 'Promising Beginner',
          description: 'Reached 25 points',
          icon: '🌟',
        ),
      if (achievements['points_50'] == true)
        Achievement(
          title: 'Dedicated Student',
          description: 'Reached 50 points',
          icon: '🏆',
        ),
      if (achievements['points_100'] == true)
        Achievement(
          title: 'Knowledge Master',
          description: 'Reached 100 points',
          icon: '👑',
        ),
      if (achievements['level_5'] == true)
        Achievement(
          title: 'Explorer',
          description: 'Reached level 5',
          icon: '🎯',
        ),
      if (achievements['level_10'] == true)
        Achievement(
          title: 'Conqueror',
          description: 'Completed all levels',
          icon: '🏅',
        ),
      if (achievements['perfect_3'] == true)
        Achievement(
          title: 'Precision',
          description: 'Got perfect score in 3 levels',
          icon: '⭐',
        ),
      if (achievements['perfect_5'] == true)
        Achievement(
          title: 'Perfection',
          description: 'Got perfect score in 5 levels',
          icon: '🌠',
        ),
    ];
  }
} 