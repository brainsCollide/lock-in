class DailyCheckIn {
  final int energy; // 0-2
  final double effort; // 0-100
  final int timeSpent; // 0-2
  final int mood; // 0-3

  DailyCheckIn({
    required this.energy,
    required this.effort,
    required this.timeSpent,
    required this.mood,
  });
}
