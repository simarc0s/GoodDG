import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'levels_page.dart';
import '../services/notification_service.dart';
import 'daily_quiz_page.dart';
import 'cultural_module_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Login status indicator
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer<AuthService>(
              builder: (context, auth, _) {
                if (auth.isAuthenticating) {
                  return const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                }
                if (auth.isAuthenticated) {
                  return Row(
                    children: [
                      if (auth.userData?['picture'] != null)
                        CircleAvatar(
                          radius: 15,
                          backgroundImage:
                              NetworkImage(auth.userData!['picture']),
                        )
                      else
                        const CircleAvatar(
                          radius: 15,
                          child: Icon(Icons.person, size: 20),
                        ),
                      const SizedBox(width: 8),
                      Text(
                        auth.userData?['name'] ?? 'User',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                }
                return const Text(
                  'Not logged in',
                  style: TextStyle(color: Colors.white),
                );
              },
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  'Welcome to GoodDG!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildButton(
                      context,
                      'Quiz Diário 🎯',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const DailyQuizPage()),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildButton(
                      context,
                      'Ver Níveis',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LevelsPage()),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildButton(
                      context,
                      'Módulo Cultural',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const CulturalModulePage()),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Consumer<AuthService>(
                      builder: (context, auth, _) {
                        return _buildButton(
                          context,
                          auth.isAuthenticated ? 'Sign Out' : 'Sign In',
                          () async {
                            try {
                              if (auth.isAuthenticated) {
                                await auth.signOut();
                              } else {
                                final success = await auth.signIn();
                                if (!success && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          'Failed to sign in. Please try again.'),
                                    ),
                                  );
                                }
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Error: ${e.toString()}'),
                                  ),
                                );
                              }
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        NotificationService().showInstantNotification(
                          id: 100,
                          title: 'Teste de Notificação! 🎯',
                          body:
                              'Esta é uma notificação de teste. O sistema está funcionando!',
                        );
                      },
                      child: const Text('Testar Notificação'),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        // Reagenda as notificações diárias
                        await NotificationService().scheduleDailyNotification(
                          id: 1,
                          title: 'Hora do Quiz Diário! 🎯',
                          body:
                              'Venha testar seus conhecimentos e ganhar recompensas!',
                          hour: 10,
                          minute: 0,
                        );
                        await NotificationService().scheduleDailyNotification(
                          id: 2,
                          title: 'Não perca suas recompensas! 🎁',
                          body: 'Complete o quiz diário e ganhe pontos extras!',
                          hour: 18,
                          minute: 0,
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Notificações diárias reagendadas com sucesso!'),
                          ),
                        );
                      },
                      child: const Text('Reagendar Notificações Diárias'),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(
      BuildContext context, String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigo[900],
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 2,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
