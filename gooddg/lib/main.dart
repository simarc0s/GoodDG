import 'package:flutter/material.dart';
import 'services/user_data_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/question_model.dart';
import 'models/quiz_model.dart';
import 'pages/home_page.dart';
import 'services/quiz_service.dart';
import 'services/auth_service.dart';
import 'services/notification_service.dart';
import 'services/user_profile_service.dart';
import 'models/user_profile_model.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapters
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(QuestionAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(QuizAdapter());
  }
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(UserProfileAdapter());
  }

  // Open boxes
  await Hive.openBox<Quiz>('quizzes');
  await Hive.openBox('userData');
  await QuizService().seedInitialQuizzes();
  await UserDataService.loadOrInitUserData();

  // Initialize profile service
  final userProfileService = UserProfileService();
  await userProfileService.initialize();

  // Initialize notification service
  await NotificationService().initialize();

  // Schedule daily notifications
  await NotificationService().scheduleDailyNotification(
    id: 1,
    title: 'Time for Daily Quiz! 🎯',
    body: 'Come test your knowledge and earn rewards!',
    hour: 10,
    minute: 0,
  );

  await NotificationService().scheduleDailyNotification(
    id: 2,
    title: 'Don\'t miss your rewards! 🎁',
    body: 'Complete the daily quiz and earn extra points!',
    hour: 18,
    minute: 0,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider.value(value: userProfileService),
      ],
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
