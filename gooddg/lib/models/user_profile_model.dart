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
    final now = DateTime.now();
    final lastQuiz = DateTime(
      lastDailyQuizDate.year,
      lastDailyQuizDate.month,
      lastDailyQuizDate.day,
    );
    final today = DateTime(now.year, now.month, now.day);
    return lastQuiz.isBefore(today);
  }

  void addQuizScore(String quizId, int score) {
    if (quizScores.containsKey(quizId)) {
      totalPoints -= quizScores[quizId]!;
    }
    
    quizScores[quizId] = score;
    totalPoints += score;
    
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
    if (totalPoints >= 25 && !achievements.containsKey('points_25')) {
      achievements['points_25'] = true;
    }
    if (totalPoints >= 50 && !achievements.containsKey('points_50')) {
      achievements['points_50'] = true;
    }
    if (totalPoints >= 100 && !achievements.containsKey('points_100')) {
      achievements['points_100'] = true;
    }

    if (highestLevel >= 5 && !achievements.containsKey('level_5')) {
      achievements['level_5'] = true;
    }
    if (highestLevel >= 10 && !achievements.containsKey('level_10')) {
      achievements['level_10'] = true;
    }

    int perfectScores = quizScores.values.where((score) => score == 3).length;
    if (perfectScores >= 3 && !achievements.containsKey('perfect_3')) {
      achievements['perfect_3'] = true;
    }
    if (perfectScores >= 5 && !achievements.containsKey('perfect_5')) {
      achievements['perfect_5'] = true;
    }
  }

  List<Achievement> getAchievements() {
    return [
      if (achievements['points_25'] == true)
        Achievement(
          title: 'Iniciante Promissor',
          description: 'Alcançou 25 pontos',
          icon: '🌟',
        ),
      if (achievements['points_50'] == true)
        Achievement(
          title: 'Estudante Dedicado',
          description: 'Alcançou 50 pontos',
          icon: '🏆',
        ),
      if (achievements['points_100'] == true)
        Achievement(
          title: 'Mestre do Conhecimento',
          description: 'Alcançou 100 pontos',
          icon: '👑',
        ),
      if (achievements['level_5'] == true)
        Achievement(
          title: 'Explorador',
          description: 'Chegou ao nível 5',
          icon: '🎯',
        ),
      if (achievements['level_10'] == true)
        Achievement(
          title: 'Conquistador',
          description: 'Completou todos os níveis',
          icon: '🏅',
        ),
      if (achievements['perfect_3'] == true)
        Achievement(
          title: 'Precisão',
          description: 'Obteve pontuação perfeita em 3 níveis',
          icon: '⭐',
        ),
      if (achievements['perfect_5'] == true)
        Achievement(
          title: 'Perfeição',
          description: 'Obteve pontuação perfeita em 5 níveis',
          icon: '🌠',
        ),
    ];
  }
} 