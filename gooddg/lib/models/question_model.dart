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

  Question({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}
