import 'package:hive/hive.dart';
import 'question_model.dart';

part 'quiz_model.g.dart';

@HiveType(typeId: 1)
class Quiz extends HiveObject {
  @HiveField(0)
  final int level;

  @HiveField(1)
  final List<Question> questions;

  Quiz({
    required this.level,
    required this.questions,
  });
}
