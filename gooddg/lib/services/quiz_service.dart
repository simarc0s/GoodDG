import 'package:hive/hive.dart';
import '../models/quiz_model.dart';
import '../models/question_model.dart';
import '../utils/questions_data.dart';
import '../services/user_profile_service.dart';
import 'dart:math';

class QuizService {
  static final QuizService _instance = QuizService._internal();
  factory QuizService() => _instance;
  QuizService._internal();

  final _quizBox = Hive.box<Quiz>('quizzes');
  final _random = Random();

  Quiz? getQuizByLevel(int level) {
    // Each level has 3 questions
    final startIndex = (level - 1) * 3;
    final endIndex = startIndex + 3;

    if (startIndex >= sampleQuestions.length) return null;

    final questions = sampleQuestions.sublist(
      startIndex,
      endIndex > sampleQuestions.length ? sampleQuestions.length : endIndex,
    );

    return Quiz(
      level: level,
      questions: questions,
    );
  }

  int getRequiredScoreForLevel(int level) {
    return 2;
  }

  Future<void> seedInitialQuizzes() async {
    final box = await Hive.openBox<Quiz>('quizzes');
    if (box.isEmpty) {
      // Create quizzes for each level using questions from questions_data.dart
      for (int level = 1; level <= 10; level++) {
        final startIndex = (level - 1) * 3;
        final endIndex = startIndex + 3;
        
        if (startIndex >= sampleQuestions.length) break;
        
        final questions = sampleQuestions.sublist(
          startIndex,
          endIndex > sampleQuestions.length ? sampleQuestions.length : endIndex,
        );
        
        final quiz = Quiz(
          level: level,
          questions: questions,
        );
        
        await box.add(quiz);
      }
    }
  }

  List<Question> _getRandomQuestions(int count) {
    print('Getting $count random questions...');
    if (sampleQuestions.isEmpty) {
      print('No questions available in sampleQuestions');
      return [];
    }

    print('Total available questions: ${sampleQuestions.length}');
    final availableQuestions = List<Question>.from(sampleQuestions);
    final selectedQuestions = <Question>[];

    while (selectedQuestions.length < count && availableQuestions.isNotEmpty) {
      final randomIndex = _random.nextInt(availableQuestions.length);
      selectedQuestions.add(availableQuestions.removeAt(randomIndex));
    }

    print('Selected ${selectedQuestions.length} questions');
    return selectedQuestions;
  }

  Quiz? getDailyQuiz() {
    final userProfileService = UserProfileService();
    print('Checking if user can take daily quiz...');
    if (!userProfileService.canTakeDailyQuiz()) {
      print('User cannot take daily quiz today - cooldown active');
      return null;
    }

    print('Getting daily quiz from box...');
    var dailyQuiz = _quizBox.get('daily_quiz');
    if (dailyQuiz == null) {
      print('No daily quiz found, creating new one...');
      try {
        // Create a new daily quiz with 3 random questions
        print('Getting random questions...');
        final questions = _getRandomQuestions(3);
        print('Got ${questions.length} random questions');
        if (questions.isNotEmpty) {
          dailyQuiz = Quiz(
            level: 0, // Level 0 indicates it's a daily quiz
            questions: questions,
          );
          print('Saving daily quiz to box...');
          _quizBox.put('daily_quiz', dailyQuiz);
          print('Daily quiz saved successfully');
        } else {
          print('Could not get questions for daily quiz');
          return null;
        }
      } catch (e) {
        print('Error creating daily quiz: $e');
        return null;
      }
    } else {
      print('Found existing daily quiz');
    }
    return dailyQuiz;
  }

  Future<void> completeDailyQuiz(int score) async {
    final userProfileService = UserProfileService();
    print('Completing daily quiz with score: $score');
    await userProfileService.updateQuizScore('daily_quiz', score);
    await userProfileService.completeDailyQuiz();
    print('Removing daily quiz from box...');
    await _quizBox.delete('daily_quiz'); // Remove daily quiz after completion
    print('Daily quiz completed and removed');
  }

  bool canTakeDailyQuiz() {
    final userProfileService = UserProfileService();
    return userProfileService.canTakeDailyQuiz();
  }

  Future<void> resetDailyQuizIfNeeded() async {
    print('Checking if daily quiz needs reset...');
    final userProfileService = UserProfileService();
    if (userProfileService.canTakeDailyQuiz()) {
      final dailyQuiz = _quizBox.get('daily_quiz');
      if (dailyQuiz == null) {
        print('Creating new daily quiz...');
        getDailyQuiz(); // Create a new quiz
        print('Daily quiz created');
      } else {
        print('Daily quiz already exists');
      }
    } else {
      print('Daily quiz does not need reset');
    }
  }
}
