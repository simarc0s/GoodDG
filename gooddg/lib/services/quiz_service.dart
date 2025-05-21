import 'package:hive/hive.dart';
import '../models/quiz_model.dart';
import '../models/question_model.dart';
import '../utils/questions_data.dart';

class QuizService {
  final Box<Quiz> _quizBox = Hive.box<Quiz>('quizzes');

  /// Returns the quiz for a specific level
  Quiz? getQuizByLevel(int level) {
    return _quizBox.values.firstWhere(
      (quiz) => quiz.level == level,
      orElse: () => Quiz(level: level, questions: []),
    );
  }

  /// Initializes quizzes only if there are none
  Future<void> seedInitialQuizzes() async {
    if (_quizBox.isNotEmpty) return;

    // Create quizzes for each level with appropriate questions
    final List<Quiz> quizzes = [];
    
    // Level 1 - Basic Greetings and Simple Words
    quizzes.add(Quiz(
      level: 1,
      questions: sampleQuestions.sublist(0, 3),
    ));

    // Level 2 - Basic Animals and Colors
    quizzes.add(Quiz(
      level: 2,
      questions: sampleQuestions.sublist(3, 6),
    ));

    // Level 3 - Simple Sentences
    quizzes.add(Quiz(
      level: 3,
      questions: sampleQuestions.sublist(6, 9),
    ));

    // Level 4 - Numbers and Time
    quizzes.add(Quiz(
      level: 4,
      questions: sampleQuestions.sublist(9, 12),
    ));

    // Level 5 - Family Members
    quizzes.add(Quiz(
      level: 5,
      questions: sampleQuestions.sublist(12, 15),
    ));

    // Level 6 - Food and Drinks
    quizzes.add(Quiz(
      level: 6,
      questions: sampleQuestions.sublist(15, 18),
    ));

    // Level 7 - Places
    quizzes.add(Quiz(
      level: 7,
      questions: sampleQuestions.sublist(18, 21),
    ));

    // Level 8 - Weather
    quizzes.add(Quiz(
      level: 8,
      questions: sampleQuestions.sublist(21, 24),
    ));

    // Level 9 - Hobbies
    quizzes.add(Quiz(
      level: 9,
      questions: sampleQuestions.sublist(24, 27),
    ));

    // Level 10 - Common Verbs
    quizzes.add(Quiz(
      level: 10,
      questions: sampleQuestions.sublist(27, 30),
    ));

    // Add all quizzes to the box
    for (var quiz in quizzes) {
      await _quizBox.add(quiz);
    }
  }

  /// Gets the total number of questions in a level
  int getQuestionCountForLevel(int level) {
    final quiz = getQuizByLevel(level);
    return quiz?.questions.length ?? 0;
  }

  /// Gets the required score to pass a level (currently 70%)
  int getRequiredScoreForLevel(int level) {
    final totalQuestions = getQuestionCountForLevel(level);
    return (totalQuestions * 0.7).ceil(); // 70% correct to pass
  }

  /// Checks if the score is sufficient to pass the level
  bool hasPassedLevel(int level, int score) {
    return score >= getRequiredScoreForLevel(level);
  }
}