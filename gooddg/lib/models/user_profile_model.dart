import 'package:hive/hive.dart';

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

  UserProfile({
    required this.githubId,
    required this.username,
    this.name,
    this.avatarUrl,
    this.highestLevel = 1,
    Map<String, int>? quizScores,
    DateTime? lastDailyQuizDate,
    this.totalPoints = 0,
  }) : 
    this.quizScores = quizScores ?? {},
    this.lastDailyQuizDate = lastDailyQuizDate ?? DateTime.now();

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
    quizScores[quizId] = score;
    totalPoints += score;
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
} 