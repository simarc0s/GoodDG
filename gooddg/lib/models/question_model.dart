import 'package:hive/hive.dart';

part 'question_model.g.dart';

@HiveType(typeId: 0)
class Question extends HiveObject {
  @HiveField(0)
  final String text;

  @HiveField(1)
  final List<String> options;

  @HiveField(2)
  final int correctOptionIndex;

  @HiveField(3)
  final String explanation;

  Question({
    required this.text,
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
  });
}