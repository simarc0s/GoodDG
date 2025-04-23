import 'package:hive/hive.dart';

class UserDataService {
  static Future<void> loadOrInitUserData() async {
    final box = Hive.box('userData');
    if (!box.containsKey('highestLevel')) {
      await box.put('highestLevel', 1);
    }
  }

  static int getHighestLevelUnlocked() {
    final box = Hive.box('userData');
    return box.get('highestLevel', defaultValue: 1);
  }

  static Future<void> setHighestLevelUnlocked(int level) async {
    final box = Hive.box('userData');
    await box.put('highestLevel', level);
  }
}
