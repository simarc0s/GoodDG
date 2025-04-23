import 'package:hive/hive.dart';
import '../models/quiz_model.dart';
import '../models/question_model.dart';

class QuizService {
  final Box<Quiz> _quizBox = Hive.box<Quiz>('quizzes');

  /// Retorna o quiz de um nível específico
  Quiz? getQuizByLevel(int level) {
    return _quizBox.values.firstWhere(
      (quiz) => quiz.level == level,
      orElse: () => Quiz(level: level, questions: []),
    );
  }

  /// Inicializa quizzes apenas se ainda não houver nenhum
  Future<void> seedInitialQuizzes() async {
    if (_quizBox.isNotEmpty) return;

    final quizzes = [
      Quiz(
        level: 1,
        questions: [
          Question(
            question: "What is the capital of England?",
            options: ["London", "Paris", "Berlin", "Madrid"],
            correctIndex: 0,
          ),
          Question(
            question: "Translate: 'Dog' in Portuguese.",
            options: ["Cão", "Gato", "Pato", "Cavalo"],
            correctIndex: 0,
          ),
        ],
      ),
      Quiz(
        level: 2,
        questions: [
          Question(
            question: "Which country is part of the UK?",
            options: ["Scotland", "Spain", "Italy", "Germany"],
            correctIndex: 0,
          ),
          Question(
            question: "What is 'Hello' in English?",
            options: ["Hi", "Ciao", "Salut", "Olá"],
            correctIndex: 0,
          ),
        ],
      ),
    ];

    for (var quiz in quizzes) {
      await _quizBox.add(quiz);
    }
  }
}
