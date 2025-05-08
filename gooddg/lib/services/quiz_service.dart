import 'package:hive/hive.dart';
import '../models/quiz_model.dart';
import '../models/question_model.dart';
import '../utils/questions_data.dart';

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
          sampleQuestions[0], // Casa -> House (múltipla escolha)
          sampleQuestions[3], // Dog significa cão (verdadeiro/falso)
          sampleQuestions[6], // Eu ___ à escola (preencher)
        ],
      ),
      Quiz(
        level: 2,
        questions: [
          sampleQuestions[1], // Bom dia -> Good morning (múltipla escolha)
          sampleQuestions[4], // Carro é cat (verdadeiro/falso)
          sampleQuestions[7], // Ela ___ um telemóvel (preencher)
          Question(
            question: 'Como se diz "amigo" em inglês?',
            options: ['Friend', 'Teacher', 'Doctor', 'Dog'],
            correctIndex: 0,
            type: 'multiple_choice',
            explanation: '"Amigo" em inglês é "friend".',
          ),
        ],
      ),
      Quiz(
        level: 3,
        questions: [
          sampleQuestions[2], // Eu ___ um livro (múltipla escolha)
          sampleQuestions[5], // I am -> Eu sou (verdadeiro/falso)
          sampleQuestions[8], // Nós ___ em Lisboa (preencher)
          Question(
            question: 'O sol é amarelo.',
            options: ['Verdadeiro', 'Falso'],
            correctIndex: 0,
            type: 'true_false',
            explanation: 'O sol parece amarelo, por isso é verdadeiro.',
          ),
          Question(
            question: 'Ele ___ café todas as manhãs.',
            options: ['drinks', 'reads', 'writes', 'plays'],
            correctIndex: 0,
            type: 'fill_in_the_blank',
            explanation: 'A palavra correta é "drinks" (bebe), pois ele bebe café.',
          ),
        ],
      ),
    ];

    for (var quiz in quizzes) {
      await _quizBox.add(quiz);
    }
  }
}