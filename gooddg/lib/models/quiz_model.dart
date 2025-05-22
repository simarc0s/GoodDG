import 'package:hive/hive.dart';
import 'question_model.dart';

part 'quiz_model.g.dart';

@HiveType(typeId: 1)
class Quiz extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final List<Question> questions;

  @HiveField(4)
  final int difficulty;

  @HiveField(5)
  bool isCompleted;

  @HiveField(6)
  int? score;

  @HiveField(7)
  bool isDailyQuiz;

  @HiveField(8)
  DateTime? lastCompletionDate;

  Quiz({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
    required this.difficulty,
    this.isCompleted = false,
    this.score,
    this.isDailyQuiz = false,
    this.lastCompletionDate,
  });

  bool get canTakeDailyQuiz {
    if (!isDailyQuiz) return true;
    if (lastCompletionDate == null) return true;
    
    final now = DateTime.now();
    final lastCompletion = DateTime(
      lastCompletionDate!.year,
      lastCompletionDate!.month,
      lastCompletionDate!.day,
    );
    final today = DateTime(now.year, now.month, now.day);
    
    return lastCompletion.isBefore(today);
  }
}
