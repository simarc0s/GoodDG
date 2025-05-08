import 'package:hive/hive.dart';

part 'question_model.g.dart';

@HiveType(typeId: 0)
class Question extends HiveObject {
  @HiveField(0)
  final String question;

  @HiveField(1)
  final List<String> options;

  @HiveField(2)
  final int correctIndex;

  @HiveField(3)
  final String type; // multiple_choice, true_false, fill_in_the_blank

  @HiveField(4)
  final String? explanation; // Opcional, para feedback

  Question({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.type,
    this.explanation,
  });
}