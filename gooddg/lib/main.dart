import 'package:flutter/material.dart';
import 'services/user_data_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/question_model.dart';
import 'models/quiz_model.dart';
import 'pages/home_page.dart';
import 'services/quiz_service.dart';
import 'services/auth_service.dart';
import 'services/notification_service.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa Hive
  await Hive.initFlutter();

  // Regista os adapters
  Hive.registerAdapter(QuestionAdapter());
  Hive.registerAdapter(QuizAdapter());

  // Abre as caixas
  await Hive.openBox<Quiz>('quizzes');
  await Hive.openBox('userData');
  await QuizService().seedInitialQuizzes();
  await UserDataService.loadOrInitUserData();

  // Inicializa o serviço de notificações
  await NotificationService().initialize();
  
  // Agenda notificações diárias
  await NotificationService().scheduleDailyNotification(
    id: 1,
    title: 'Hora do Quiz Diário! 🎯',
    body: 'Venha testar seus conhecimentos e ganhar recompensas!',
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
  
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoodDG',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
