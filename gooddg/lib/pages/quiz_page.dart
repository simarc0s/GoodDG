import 'package:flutter/material.dart';
import '../models/question_model.dart';
import '../services/quiz_service.dart';

class QuizPage extends StatefulWidget {
  final int level;

  const QuizPage({super.key, required this.level});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Question> questions = [];
  int currentQuestionIndex = 0;
  int score = 0;
  bool answered = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadQuiz();
  }

  Future<void> loadQuiz() async {
    final quiz = QuizService().getQuizByLevel(widget.level);

    if (quiz != null && quiz.questions.isNotEmpty) {
      setState(() {
        questions = quiz.questions;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Erro'),
            content: const Text('Nenhum quiz encontrado para este nível.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: const Text('Voltar'),
              ),
            ],
          ),
        );
      });
    }
  }

  void checkAnswer(int selectedIndex) {
    if (answered) return;
    setState(() {
      answered = true;
      if (selectedIndex == questions[currentQuestionIndex].correctIndex) {
        score++;
      }
    });

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        if (currentQuestionIndex < questions.length - 1) {
          currentQuestionIndex++;
          answered = false;
        } else {
          bool passed = score == questions.length;
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Fim do Quiz'),
              content: Text('Pontuação: $score/${questions.length}'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop(passed);
                  },
                  child: const Text('Voltar'),
                ),
              ],
            ),
          );
        }
      });
    });
  }

  Widget buildQuestionContent(Question question) {
    switch (question.type) {
      case 'true_false':
        return Column(
          children: [
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  onPressed: answered ? null : () => checkAnswer(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (i == question.correctIndex ? Colors.green : Colors.red)
                        : Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        );
      case 'fill_in_the_blank':
        // Divide a frase em partes antes e depois do espaço em branco
        final parts = question.question.split('___');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${parts[0]} ___ ${parts.length > 1 ? parts[1] : ''}',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  onPressed: answered ? null : () => checkAnswer(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (i == question.correctIndex ? Colors.green : Colors.red)
                        : Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        );
      case 'multiple_choice':
      default:
        return Column(
          children: [
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  onPressed: answered ? null : () => checkAnswer(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (i == question.correctIndex ? Colors.green : Colors.red)
                        : Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('Sem perguntas disponíveis.')),
      );
    }

    final question = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: Text('Quiz - Nível ${widget.level}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Pergunta ${currentQuestionIndex + 1} de ${questions.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              question.type != 'fill_in_the_blank' ? question.question : '',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            buildQuestionContent(question),
          ],
        ),
      ),
    );
  }
}