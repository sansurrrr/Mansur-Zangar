import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_tracker_kz/features/habits/application/habits_provider.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';

enum StatsPeriod { today, week, month, all }

class StatsState {
  final StatsPeriod period;
  final int total;
  final int completed;
  final int inProgress;
  final int notStarted;
  final double avgProgress;
  final double completionPercent;
  final List<double> weeklyBars;
  final List<Habit> topStreaks;
  final List<Habit> topHabits;
  final List<Habit> recentAchievements;

  const StatsState({
    required this.period,
    required this.total,
    required this.completed,
    required this.inProgress,
    required this.notStarted,
    required this.avgProgress,
    required this.completionPercent,
    required this.weeklyBars,
    required this.topStreaks,
    required this.topHabits,
    required this.recentAchievements,
  });

  StatsState copyWith({
    StatsPeriod? period,
    int? total,
    int? completed,
    int? inProgress,
    int? notStarted,
    double? avgProgress,
    double? completionPercent,
    List<double>? weeklyBars,
    List<Habit>? topStreaks,
    List<Habit>? topHabits,
    List<Habit>? recentAchievements,
  }) {
    return StatsState(
      period: period ?? this.period,
      total: total ?? this.total,
      completed: completed ?? this.completed,
      inProgress: inProgress ?? this.inProgress,
      notStarted: notStarted ?? this.notStarted,
      avgProgress: avgProgress ?? this.avgProgress,
      completionPercent: completionPercent ?? this.completionPercent,
      weeklyBars: weeklyBars ?? this.weeklyBars,
      topStreaks: topStreaks ?? this.topStreaks,
      topHabits: topHabits ?? this.topHabits,
      recentAchievements: recentAchievements ?? this.recentAchievements,
    );
  }
}

class StatsNotifier extends StateNotifier<StatsState> {
  final Ref _ref;
  StatsNotifier(this._ref)
      : super(const StatsState(
          period: StatsPeriod.week,
          total: 0,
          completed: 0,
          inProgress: 0,
          notStarted: 0,
          avgProgress: 0,
          completionPercent: 0,
          weeklyBars: [0, 0, 0, 0, 0, 0, 0],
          topStreaks: [],
          topHabits: [],
          recentAchievements: [],
        )) {
    _recompute();
    _ref.listen<List<Habit>>(habitsNotifierProvider, (_, __) => _recompute(), fireImmediately: false);
  }

  void setPeriod(StatsPeriod p) {
    if (p == state.period) return;
    state = state.copyWith(period: p);
    _recompute();
  }

  void _recompute() {
    final habits = _ref.read(habitsNotifierProvider);
    final total = habits.length;
    final completed = habits.where((h) => h.progress >= 1.0).length;
    final inProgress = habits.where((h) => h.progress > 0 && h.progress < 1.0).length;
    final notStarted = habits.where((h) => h.progress == 0).length;
    final avgProgress = total == 0 ? 0.0 : habits.map((h) => h.progress).fold<double>(0.0, (a, b) => a + b) / total;
    final completionPercent = total == 0 ? 0.0 : completed / total;

    final topStreaks = [...habits]..sort((a, b) => b.streak.compareTo(a.streak));
    final topHabits = [...habits]..sort((a, b) => b.progress.compareTo(a.progress));
    final recentAchievements = habits.where((h) => h.progress >= 1.0).toList();

    final bars = List<double>.filled(7, 0.0);
    for (int i = 0; i < bars.length; i++) {
      bars[i] = avgProgress;
    }

    state = state.copyWith(
      total: total,
      completed: completed,
      inProgress: inProgress,
      notStarted: notStarted,
      avgProgress: avgProgress,
      completionPercent: completionPercent,
      weeklyBars: bars,
      topStreaks: topStreaks.take(3).toList(),
      topHabits: topHabits.take(3).toList(),
      recentAchievements: recentAchievements.take(5).toList(),
    );
  }
}

final statsNotifierProvider = StateNotifierProvider<StatsNotifier, StatsState>((ref) {
  return StatsNotifier(ref);
});
