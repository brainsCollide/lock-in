import '../../data/models/daily_checkin.dart';

double calculateLockInScore(DailyCheckIn data) {
  final energyScore = (data.energy + 1) / 3;
  final effortScore = data.effort / 100;
  final timeScore = (data.timeSpent + 1) / 3;
  final moodScore = (data.mood + 1) / 4;

  final score =
      (energyScore * 0.25) +
      (effortScore * 0.35) +
      (timeScore * 0.2) +
      (moodScore * 0.2);

  return score.clamp(0.0, 1.0);
}
