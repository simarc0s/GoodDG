import 'package:flutter/material.dart';
import '../utils/questions_data.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int score = 0;
  bool answered = false;

  void checkAnswer(int selectedIndex) {
    if (answered) return; // evita múltiplos cliques
    setState(() {
      answered = true;
      if (selectedIndex == sampleQuestions[currentQuestionIndex].correctIndex) {
        score++;
      }
    });

    // Espera 1 segundo e vai para a próxima pergunta
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        if (currentQuestionIndex < sampleQuestions.length - 1) {
          currentQuestionIndex++;
          answered = false;
        } else {
          // fim do quiz
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Fim do Quiz'),
              content: Text('Pontuação: $score/${sampleQuestions.length}'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // fecha o dialog
                    Navigator.of(context).pop(); // volta ao menu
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

  @override
  Widget build(BuildContext context) {
    final question = sampleQuestions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pergunta ${currentQuestionIndex + 1} de ${sampleQuestions.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(question.question, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            for (int i = 0; i < question.options.length; i++)
              ElevatedButton(
                onPressed: () => checkAnswer(i),
                style: ElevatedButton.styleFrom(
                  backgroundColor: answered
                      ? (i == question.correctIndex
                          ? Colors.green
                          : Colors.red)
                      : null,
                ),
                child: Text(question.options[i]),
              ),
          ],
        ),
      ),
    );
  }
}
