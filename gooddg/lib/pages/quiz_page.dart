import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/quiz_service.dart';
import '../services/user_profile_service.dart';
import '../models/quiz_model.dart';

class QuizPage extends StatefulWidget {
  final int level;

  const QuizPage({super.key, required this.level});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with SingleTickerProviderStateMixin {
  late Quiz? quiz;
  int currentQuestionIndex = 0;
  int score = 0;
  bool showResult = false;
  bool hasAnswered = false;
  int? selectedAnswerIndex;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  bool showExplanation = false;

  @override
  void initState() {
    super.initState();
    quiz = QuizService().getQuizByLevel(widget.level);
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _handleAnswer(int answerIndex) {
    if (hasAnswered) return;

    final isCorrect = answerIndex == quiz!.questions[currentQuestionIndex].correctOptionIndex;

    setState(() {
      hasAnswered = true;
      selectedAnswerIndex = answerIndex;
      showExplanation = true;

      if (isCorrect) {
        score++;
      }
    });

    _slideController.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      _slideController.reverse().then((_) {
        if (!mounted) return;

        if (currentQuestionIndex < quiz!.questions.length - 1) {
          setState(() {
            currentQuestionIndex++;
            hasAnswered = false;
            selectedAnswerIndex = null;
            showExplanation = false;
          });
        } else {
          _finishQuiz();
        }
      });
    });
  }

  void _finishQuiz() async {
    final userProfileService = Provider.of<UserProfileService>(context, listen: false);
    final requiredScore = QuizService().getRequiredScoreForLevel(widget.level);
    final passed = score >= requiredScore;

    if (passed) {
      await userProfileService.updateQuizScore('level_${widget.level}', score);
    }

    setState(() {
      showResult = true;
    });

    if (!mounted) return;
    
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pop<bool>(context, passed);
    });
  }

  Widget _buildExplanationCard() {
    final isCorrect = selectedAnswerIndex == quiz!.questions[currentQuestionIndex].correctOptionIndex;
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCorrect ? Colors.green.shade50 : Colors.red.shade50,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isCorrect ? Colors.green : Colors.red,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? Colors.green : Colors.red,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  isCorrect ? 'Correto!' : 'Incorreto!',
                  style: TextStyle(
                    color: isCorrect ? Colors.green.shade900 : Colors.red.shade900,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              quiz!.questions[currentQuestionIndex].explanation ?? 'Sem explicação disponível.',
              style: TextStyle(
                color: isCorrect ? Colors.green.shade900 : Colors.red.shade900,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (quiz == null) {
      return const Scaffold(
        body: Center(
          child: Text('Erro ao carregar o quiz'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Nível ${widget.level}'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.indigo.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    LinearProgressIndicator(
                      value: (currentQuestionIndex + 1) / quiz!.questions.length,
                      backgroundColor: Colors.indigo.shade100,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
                    ),
                    const SizedBox(height: 24),
                    if (!showResult) ...[
                      Text(
                        'Questão ${currentQuestionIndex + 1} de ${quiz!.questions.length}',
                        style: TextStyle(
                          color: Colors.indigo.shade900,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          quiz!.questions[currentQuestionIndex].text,
                          style: TextStyle(
                            color: Colors.indigo.shade900,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (!showResult) ...[
                Expanded(
                  child: Stack(
                    children: [
                      ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: quiz!.questions[currentQuestionIndex].options.length,
                        itemBuilder: (context, index) {
                          final isCorrect = index == quiz!.questions[currentQuestionIndex].correctOptionIndex;
                          final isSelected = selectedAnswerIndex == index;
                          Color backgroundColor = Colors.white;
                          Color textColor = Colors.indigo.shade900;
                          Color borderColor = Colors.indigo.shade200;

                          if (hasAnswered) {
                            if (isCorrect) {
                              backgroundColor = Colors.green.shade100;
                              borderColor = Colors.green;
                              textColor = Colors.green.shade900;
                            } else if (isSelected) {
                              backgroundColor = Colors.red.shade100;
                              borderColor = Colors.red;
                              textColor = Colors.red.shade900;
                            }
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: InkWell(
                              onTap: hasAnswered ? null : () => _handleAnswer(index),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                                decoration: BoxDecoration(
                                  color: backgroundColor,
                                  border: Border.all(color: borderColor, width: 2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        quiz!.questions[currentQuestionIndex].options[index],
                                        style: TextStyle(
                                          color: textColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    if (hasAnswered && (isCorrect || isSelected)) ...[
                                      const SizedBox(width: 8),
                                      Icon(
                                        isCorrect ? Icons.check_circle : Icons.cancel,
                                        color: isCorrect ? Colors.green : Colors.red,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      if (showExplanation)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: _buildExplanationCard(),
                        ),
                    ],
                  ),
                ),
              ] else ...[
                const Spacer(),
                Icon(
                  score >= QuizService().getRequiredScoreForLevel(widget.level)
                      ? Icons.check_circle
                      : Icons.cancel,
                  size: 80,
                  color: score >= QuizService().getRequiredScoreForLevel(widget.level)
                      ? Colors.green
                      : Colors.red,
                ),
                const SizedBox(height: 24),
                Text(
                  score >= QuizService().getRequiredScoreForLevel(widget.level)
                      ? 'Parabéns!\nVocê completou o nível!'
                      : 'Tente novamente!\nVocê precisa de mais pontos.',
                  style: TextStyle(
                    color: Colors.indigo.shade900,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    'Pontuação: $score/${quiz!.questions.length}',
                    style: TextStyle(
                      color: Colors.indigo.shade900,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}