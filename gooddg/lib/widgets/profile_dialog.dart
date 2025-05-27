import 'package:flutter/material.dart';
import '../models/achievement_model.dart';
import '../services/user_profile_service.dart';
import '../services/auth_service.dart';
import '../services/notification_service.dart';
import 'package:provider/provider.dart';

class ProfileDialog extends StatelessWidget {
  const ProfileDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfileService = Provider.of<UserProfileService>(context);
    final authService = Provider.of<AuthService>(context);
    final achievements = userProfileService.currentProfile?.getAchievements() ?? [];
    final totalPoints = userProfileService.getTotalPoints();
    final highestLevel = userProfileService.getHighestLevel();

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              userProfileService.currentProfile?.name ?? 
              userProfileService.currentProfile?.username ?? 
              'Utilizador',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            CircleAvatar(
              radius: 40,
              backgroundImage: userProfileService.currentProfile?.avatarUrl != null
                  ? NetworkImage(userProfileService.currentProfile!.avatarUrl!)
                  : null,
              child: userProfileService.currentProfile?.avatarUrl == null
                  ? const Icon(Icons.person, size: 40)
                  : null,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 32),
                      const SizedBox(height: 4),
                      Text(
                        '$totalPoints',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Pontos'),
                    ],
                  ),
                  Column(
                    children: [
                      const Icon(Icons.trending_up, color: Colors.green, size: 32),
                      const SizedBox(height: 4),
                      Text(
                        '$highestLevel',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Nível'),
                    ],
                  ),
                  Column(
                    children: [
                      const Icon(Icons.emoji_events, color: Colors.orange, size: 32),
                      const SizedBox(height: 4),
                      Text(
                        '${achievements.length}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Conquistas'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Conquistas',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (achievements.isEmpty)
              const Text(
                'Completa desafios para ganhar conquistas!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: achievements.length,
                  itemBuilder: (context, index) {
                    final achievement = achievements[index];
                    return ListTile(
                      leading: Text(
                        achievement.icon,
                        style: const TextStyle(fontSize: 24),
                      ),
                      title: Text(achievement.title),
                      subtitle: Text(achievement.description),
                    );
                  },
                ),
              ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final notificationService = NotificationService();
                        await notificationService.showInstantNotification(
                          id: 0,
                          title: 'Testar Notificação',
                          body: 'Isto é uma notificação de teste!',
                        );
                      },
                      icon: const Icon(Icons.notifications),
                      label: const Text('Testar Notificação'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        await authService.signOut();
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Terminar Sessão'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fechar'),
            ),
          ],
        ),
      ),
    );
  }
} 