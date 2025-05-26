import 'package:hive/hive.dart';
import '../models/user_profile_model.dart';

class UserProfileService {
  static final UserProfileService _instance = UserProfileService._internal();
  factory UserProfileService() => _instance;
  UserProfileService._internal();

  late Box<UserProfile> _profilesBox;
  UserProfile? _currentProfile;

  Future<void> initialize() async {
    _profilesBox = await Hive.openBox<UserProfile>('userProfiles');
  }

  UserProfile? get currentProfile => _currentProfile;

  Future<UserProfile> loginUser(Map<String, dynamic> githubData) async {
    final String githubId = githubData['id'].toString();
    
    // Tenta encontrar um perfil existente
    _currentProfile = _profilesBox.get(githubId);

    // Se não existir, cria um novo
    if (_currentProfile == null) {
      _currentProfile = UserProfile(
        githubId: githubId,
        username: githubData['login'],
        name: githubData['name'],
        avatarUrl: githubData['avatar_url'],
      );
      await _profilesBox.put(githubId, _currentProfile!);
    }

    return _currentProfile!;
  }

  Future<void> logoutUser() async {
    if (_currentProfile != null) {
      await _currentProfile!.save(); // Salva quaisquer alterações pendentes
      _currentProfile = null;
    }
  }

  Future<void> updateQuizScore(String quizId, int score) async {
    if (_currentProfile != null) {
      _currentProfile!.addQuizScore(quizId, score);
    }
  }

  Future<void> updateHighestLevel(int level) async {
    if (_currentProfile != null) {
      _currentProfile!.updateHighestLevel(level);
    }
  }

  Future<void> completeDailyQuiz() async {
    if (_currentProfile != null) {
      _currentProfile!.completeDailyQuiz();
    }
  }

  bool canTakeDailyQuiz() {
    return _currentProfile?.canTakeDailyQuiz() ?? true;
  }

  int getHighestLevel() {
    return _currentProfile?.highestLevel ?? 1;
  }

  Map<String, int> getQuizScores() {
    return _currentProfile?.quizScores ?? {};
  }

  int getTotalPoints() {
    return _currentProfile?.totalPoints ?? 0;
  }
} 