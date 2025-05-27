import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import '../services/quiz_service.dart';
import '../services/user_profile_service.dart';
import 'package:provider/provider.dart';

class DailyQuizPage extends StatefulWidget {
  const DailyQuizPage({super.key});

  @override
  State<DailyQuizPage> createState() => _DailyQuizPageState();
}

class _DailyQuizPageState extends State<DailyQuizPage> with SingleTickerProviderStateMixin {
  final QuizService _quizService = QuizService();
  Quiz? dailyQuiz;
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  bool quizCompleted = false;
  int? currentScore;
  bool hasAnswered = false;
  int? selectedAnswerIndex;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  bool showExplanation = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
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
    _initializeQuiz();
  }

  Future<void> _initializeQuiz() async {
    try {
      await _quizService.resetDailyQuizIfNeeded();
      setState(() {
        dailyQuiz = _quizService.getDailyQuiz();
        isLoading = false;
      });
    } catch (e) {
      print('Error initializing quiz: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _handleAnswer(int selectedOption) {
    if (hasAnswered) return;

    final question = dailyQuiz!.questions[currentQuestionIndex];
    bool isCorrect = selectedOption == question.correctOptionIndex;

    setState(() {
      hasAnswered = true;
      selectedAnswerIndex = selectedOption;
      showExplanation = true;

      if (isCorrect) {
        correctAnswers++;
      }
    });

    _slideController.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      _slideController.reverse().then((_) {
        if (!mounted) return;

        if (currentQuestionIndex < dailyQuiz!.questions.length - 1) {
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
    final score = (correctAnswers / dailyQuiz!.questions.length * 100).round();
    final userProfileService = Provider.of<UserProfileService>(context, listen: false);
    
    await _quizService.completeDailyQuiz(score);
    await userProfileService.completeDailyQuiz();
    await userProfileService.updateQuizScore('daily_quiz', score);
    
    setState(() {
      quizCompleted = true;
      currentScore = score;
    });
  }

  Widget _buildExplanationCard() {
    final question = dailyQuiz!.questions[currentQuestionIndex];
    final isCorrect = selectedAnswerIndex == question.correctOptionIndex;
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
                  isCorrect ? 'Correct!' : 'Incorrect!',
                  style: TextStyle(
                    color: isCorrect ? Colors.green : Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              question.explanation,
              style: TextStyle(
                color: Colors.grey[800],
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
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Daily Quiz'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (dailyQuiz == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Daily Quiz'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text('Error loading daily quiz'),
        ),
      );
    }

    final userProfileService = Provider.of<UserProfileService>(context);
    if (!userProfileService.canTakeDailyQuiz()) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Daily Quiz'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.indigo.shade700,
                Colors.indigo.shade900,
              ],
            ),
          ),
          child: Center(
            child: Card(
              margin: const EdgeInsets.all(24),
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.timer_off, size: 64, color: Colors.grey),
                    const SizedBox(height: 16),
                    const Text(
                      'Daily quiz already completed!',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Come back tomorrow for a new challenge.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          const SizedBox(width: 8),
                          Text(
                            'Today\'s score: ${currentScore ?? 0}%',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.indigo.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    if (quizCompleted) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Daily Quiz'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.indigo.shade700,
                Colors.indigo.shade900,
              ],
            ),
          ),
          child: Center(
            child: Card(
              margin: const EdgeInsets.all(24),
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.celebration,
                      size: 64,
                      color: Colors.amber,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Congratulations!',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You completed the daily quiz\nScore: ${currentScore ?? 0}%',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.home),
                      label: const Text('Back to Menu'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final currentQuestion = dailyQuiz!.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Quiz'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Question ${currentQuestionIndex + 1}/${dailyQuiz!.questions.length}',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.indigo.shade700,
              Colors.indigo.shade900,
            ],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        currentQuestion.text,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (hasAnswered) ...[
                        const SizedBox(height: 16),
                        _buildExplanationCard(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: currentQuestion.options.length,
                itemBuilder: (context, index) {
                  final isCorrect = index == currentQuestion.correctOptionIndex;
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
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          border: Border.all(color: borderColor, width: 2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                currentQuestion.options[index],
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
            ),
          ],
        ),
      ),
    );
  }
} 