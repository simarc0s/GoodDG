import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/user_profile_service.dart';
import 'quiz_page.dart';

class LevelsPage extends StatefulWidget {
  const LevelsPage({super.key});

  @override
  State<LevelsPage> createState() => _LevelsPageState();
}

class _LevelsPageState extends State<LevelsPage> {
  final int totalLevels = 10;

  @override
  Widget build(BuildContext context) {
    final userProfileService = Provider.of<UserProfileService>(context);
    final highestLevelUnlocked = userProfileService.getHighestLevel();
    final quizScores = userProfileService.getQuizScores();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Percurso de Aprendizagem'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Pontos: ${userProfileService.getTotalPoints()}',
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
              Colors.indigo.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          bottom: true,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                16.0,
                16.0,
                16.0,
                MediaQuery.of(context).padding.bottom + 32.0,
              ),
              child: Column(
                children: List.generate(totalLevels, (index) {
                  final level = index + 1;
                  final isUnlocked = level <= highestLevelUnlocked;
                  final isCompleted = level < highestLevelUnlocked;
                  final levelScore = quizScores['level_$level'] ?? 0;

                  return Column(
                    children: [
                      Row(
                        children: [
                          if (level % 2 == 0) const Spacer(),
                          Expanded(
                            flex: 2,
                            child: _buildLevelButton(
                              level,
                              isUnlocked,
                              isCompleted,
                              levelScore,
                            ),
                          ),
                          if (level % 2 == 1) const Spacer(),
                        ],
                      ),
                      if (level < totalLevels)
                        SizedBox(
                          height: 60,
                          child: CustomPaint(
                            size: Size(MediaQuery.of(context).size.width * 0.5, 60),
                            painter: PathPainter(
                              isUnlocked: level < highestLevelUnlocked,
                              isLeftToRight: level % 2 == 0,
                              isCompleted: level <= (highestLevelUnlocked - 2),
                            ),
                          ),
                        ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLevelButton(int level, bool isUnlocked, bool isCompleted, int levelScore) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: isCompleted
            ? Colors.green
            : isUnlocked
                ? Colors.indigo
                : Colors.grey.shade400,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: isUnlocked ? () => _onLevelPressed(level) : null,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Nível $level',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (levelScore > 0) ...[
                  const SizedBox(height: 2),
                  Text(
                    'Pontos: $levelScore',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
                if (isCompleted) ...[
                  const SizedBox(height: 2),
                  const Icon(
                    Icons.check_circle,
                    color: Colors.white,
                    size: 16,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onLevelPressed(int level) async {
    final userProfileService = Provider.of<UserProfileService>(context, listen: false);
    
    // Start the quiz and wait for the result
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => QuizPage(level: level)),
    );

    if (mounted && result == true) {
      // Update the user's profile with the new level
      await userProfileService.updateHighestLevel(level + 1);
      setState(() {}); // Refresh the UI
    } else if (mounted) {
      // If not passed, show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não passaste este nível! Tenta novamente.')),
      );
    }
  }
}

class PathPainter extends CustomPainter {
  final bool isUnlocked;
  final bool isLeftToRight;
  final bool isCompleted;

  PathPainter({
    required this.isUnlocked,
    required this.isLeftToRight,
    required this.isCompleted,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isCompleted 
          ? Colors.green.shade400
          : isUnlocked
              ? Colors.indigo
              : Colors.grey.shade400
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    if (isLeftToRight) {
      path.moveTo(size.width * 0.25, 0);
      path.quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.5,
        size.width * 0.25,
        size.height,
      );
    } else {
      path.moveTo(size.width * 0.75, 0);
      path.quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.5,
        size.width * 0.75,
        size.height,
      );
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(PathPainter oldDelegate) =>
      isUnlocked != oldDelegate.isUnlocked ||
      isLeftToRight != oldDelegate.isLeftToRight ||
      isCompleted != oldDelegate.isCompleted;
}
