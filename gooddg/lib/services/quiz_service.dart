import 'package:hive/hive.dart';
import '../models/quiz_model.dart';
import '../models/question_model.dart';
import '../utils/questions_data.dart';

class QuizService {
  static final QuizService _instance = QuizService._internal();
  factory QuizService() => _instance;
  QuizService._internal();

  final _quizBox = Hive.box<Quiz>('quizzes');

  Quiz? getQuizByLevel(int level) {
    // Cada nível tem 3 questões
    final startIndex = (level - 1) * 3;
    final endIndex = startIndex + 3;
    
    if (startIndex >= sampleQuestions.length) return null;
    
    final questions = sampleQuestions.sublist(
      startIndex,
      endIndex > sampleQuestions.length ? sampleQuestions.length : endIndex,
    );

    return Quiz(
      id: 'level_$level',
      title: 'Nível $level',
      description: 'Questões do nível $level',
      difficulty: level,
      questions: questions,
    );
  }

  int getRequiredScoreForLevel(int level) {
    // Para passar no nível, precisa acertar pelo menos 2 de 3 questões
    return 2;
  }

  Future<void> seedInitialQuizzes() async {
    if (_quizBox.isEmpty) {
      final dailyQuiz = Quiz(
        id: 'daily_quiz',
        title: 'Daily English Challenge',
        description: 'Teste diário para praticar seu inglês! Complete para ganhar pontos extras.',
        difficulty: 2,
        isDailyQuiz: true,
        questions: [
          Question(
            text: 'Como se diz "Bom dia" em inglês?',
            options: [
              'Good afternoon',
              'Good morning',
              'Good evening',
              'Good night'
            ],
            correctOptionIndex: 1,
          ),
          Question(
            text: 'Qual é a tradução de "cat" em português?',
            options: [
              'Cachorro',
              'Pássaro',
              'Gato',
              'Coelho'
            ],
            correctOptionIndex: 2,
          ),
          Question(
            text: 'Complete a frase: "I ___ a student"',
            options: [
              'is',
              'are',
              'am',
              'be'
            ],
            correctOptionIndex: 2,
          ),
          Question(
            text: 'Qual é o plural correto de "child"?',
            options: [
              'childs',
              'childen',
              'children',
              'child'
            ],
            correctOptionIndex: 2,
          ),
          Question(
            text: 'Como se diz "vermelho" em inglês?',
            options: [
              'blue',
              'green',
              'yellow',
              'red'
            ],
            correctOptionIndex: 3,
          ),
        ],
      );

      await _quizBox.put(dailyQuiz.id, dailyQuiz);

      // Adicione outros quizzes regulares aqui
      final regularQuiz = Quiz(
        id: 'quiz_1',
        title: 'Introdução ao Design',
        description: 'Aprenda os conceitos básicos de design',
        difficulty: 1,
        questions: [
          Question(
            text: 'O que é tipografia?',
            options: [
              'Arte de desenhar',
              'Arte de escrever à mão',
              'Arte e técnica de criar e compor textos',
              'Arte de pintar letras'
            ],
            correctOptionIndex: 2,
          ),
        ],
      );

      await _quizBox.put(regularQuiz.id, regularQuiz);
    }
  }

  Quiz? getDailyQuiz() {
    return _quizBox.get('daily_quiz');
  }

  Future<void> completeDailyQuiz(int score) async {
    final dailyQuiz = getDailyQuiz();
    if (dailyQuiz != null) {
      dailyQuiz.isCompleted = true;
      dailyQuiz.score = score;
      dailyQuiz.lastCompletionDate = DateTime.now();
      await dailyQuiz.save();
    }
  }

  bool canTakeDailyQuiz() {
    final dailyQuiz = getDailyQuiz();
    return dailyQuiz?.canTakeDailyQuiz ?? false;
  }

  Future<void> resetDailyQuizIfNeeded() async {
    final dailyQuiz = getDailyQuiz();
    if (dailyQuiz != null && dailyQuiz.canTakeDailyQuiz) {
      dailyQuiz.isCompleted = false;
      dailyQuiz.score = null;
      await dailyQuiz.save();
    }
  }
}