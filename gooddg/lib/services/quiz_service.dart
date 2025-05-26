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
    // Cada nível tem 3 questões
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
      final quizzes = [
        Quiz(
          level: 1,
          questions: [
            Question(
              text: 'O que é um algoritmo?',
              options: [
                'Um tipo de linguagem de programação',
                'Uma sequência de passos para resolver um problema',
                'Um software específico',
                'Um tipo de hardware'
              ],
              correctOptionIndex: 1,
              explanation: 'Um algoritmo é uma sequência lógica e finita de instruções que devem ser seguidas para resolver um problema. É como uma receita que detalha passo a passo o que deve ser feito.',
            ),
            Question(
              text: 'Qual é a função principal de um compilador?',
              options: [
                'Executar o programa',
                'Traduzir código-fonte para linguagem de máquina',
                'Criar a interface do usuário',
                'Conectar à internet'
              ],
              correctOptionIndex: 1,
              explanation: 'O compilador é responsável por traduzir o código-fonte escrito em uma linguagem de programação para linguagem de máquina (código binário) que o computador pode executar diretamente.',
            ),
          ],
        ),
        Quiz(
          level: 2,
          questions: [
            Question(
              text: 'O que é uma variável em programação?',
              options: [
                'Um valor que nunca muda',
                'Um espaço na memória para armazenar dados',
                'Um tipo de função',
                'Um erro no código'
              ],
              correctOptionIndex: 1,
              explanation: 'Uma variável é um espaço reservado na memória do computador para armazenar dados que podem ser modificados durante a execução do programa. É como uma caixa onde você pode guardar e trocar informações.',
            ),
            Question(
              text: 'O que é um loop em programação?',
              options: [
                'Um erro no programa',
                'Uma variável especial',
                'Uma estrutura que repete um bloco de código',
                'Um tipo de dado'
              ],
              correctOptionIndex: 2,
              explanation: 'Um loop é uma estrutura de controle que permite executar um bloco de código repetidamente enquanto uma condição for verdadeira. É útil quando você precisa fazer a mesma tarefa várias vezes.',
            ),
          ],
        ),
      ];

      for (var quiz in quizzes) {
        await box.add(quiz);
      }
    }
  }

  List<Question> _getRandomQuestions(int count) {
    final availableQuestions = List<Question>.from(sampleQuestions);
    final selectedQuestions = <Question>[];

    while (selectedQuestions.length < count && availableQuestions.isNotEmpty) {
      final randomIndex = _random.nextInt(availableQuestions.length);
      selectedQuestions.add(availableQuestions.removeAt(randomIndex));
    }

    return selectedQuestions;
  }

  Quiz? getDailyQuiz() {
    var dailyQuiz = _quizBox.get('daily_quiz');
    if (dailyQuiz == null) {
      // Cria um novo quiz diário com 3 questões aleatórias
      final questions = _getRandomQuestions(3);
      dailyQuiz = Quiz(
        level: 0, // Nível 0 indica que é um quiz diário
        questions: questions,
      );
      _quizBox.put('daily_quiz', dailyQuiz);
    }
    return dailyQuiz;
  }

  Future<void> completeDailyQuiz(int score) async {
    final dailyQuiz = getDailyQuiz();
    if (dailyQuiz != null) {
      final userProfileService = UserProfileService();
      await userProfileService.completeDailyQuiz();
      await _quizBox.delete('daily_quiz'); // Remove o quiz diário após completar
    }
  }

  bool canTakeDailyQuiz() {
    final userProfileService = UserProfileService();
    return userProfileService.canTakeDailyQuiz();
  }

  Future<void> resetDailyQuizIfNeeded() async {
    final userProfileService = UserProfileService();
    if (userProfileService.canTakeDailyQuiz()) {
      await _quizBox.delete('daily_quiz'); // Remove o quiz antigo
      getDailyQuiz(); // Cria um novo quiz
    }
  }
}
