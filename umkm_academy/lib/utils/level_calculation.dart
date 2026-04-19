class LevelUtils {
  // Must match your backend transaction logic exactly
  static const int passedForLevel2 = 3;
  static const int passedForLevel3 = 6;

  static double getProgressValue(int currentLevel, int totalPassed) {
    if (currentLevel >= 3) return 1.0;

    double progress;
    if (currentLevel == 1) {
      progress = totalPassed / passedForLevel2;
    } else {
      final int passedSinceLevel2 = totalPassed - passedForLevel2;
      final int neededForLevel3 = passedForLevel3 - passedForLevel2;
      progress = (passedForLevel2 + passedSinceLevel2 / neededForLevel3) / passedForLevel3;
    }

    return progress.clamp(0.0, 1.0);
  }

  static String getProgressLabel(int currentLevel, int totalPassed) {
    if (currentLevel == 1) {
      return "$totalPassed / $passedForLevel2 kursus ke Level 2";
    } else if (currentLevel == 2) {
      return "$totalPassed / $passedForLevel3 kursus ke Level 3";
    } else {
      return "Level maksimal tercapai!";
    }
  }
}