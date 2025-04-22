import 'package:flutter/material.dart';
import '../utils/questions_data.dart';

class QuizPage extends StatefulWidget {
  final int level;

  const QuizPage({super.key, required this.level});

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
          bool passed = score == sampleQuestions.length; // Considera que o usuário passa se acertar todas as perguntas
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Fim do Quiz'),
              content: Text('Pontuação: $score/${sampleQuestions.length}'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // fecha o dialog
                    Navigator.of(context).pop(passed); // retorna o resultado do quiz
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
          mainAxisAlignment: MainAxisAlignment.center, // Ajuste para centralizar o conteúdo
          children: [
            Text(
              'Pergunta ${currentQuestionIndex + 1} de ${sampleQuestions.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(question.question, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  onPressed: () => checkAnswer(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (i == question.correctIndex
                            ? Colors.green
                            : Colors.red)
                        : Colors.blue, // Cor padrão dos botões
                    minimumSize: const Size(double.infinity, 50), // Tornar o botão retangular
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // Bordas arredondadas
                    ),
                  ),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16), // Tamanho da fonte
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
