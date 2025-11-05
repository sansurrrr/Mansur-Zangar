import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';
import 'package:habit_tracker_kz/features/habits/infrastructure/habits_repository.dart';

final habitsRepositoryProvider = Provider<HabitsRepository>((ref) {
  final box = Hive.box<Habit>('habits');
  return HabitsRepository(box);
});

class HabitsNotifier extends StateNotifier<List<Habit>> {
  final HabitsRepository _repo;
  HabitsNotifier(this._repo) : super([]) {
    _load();
  }

  Future<void> _load() async {
    final habits = await _repo.fetchAll();
    state = habits;
  }

  Future<void> reload() async {
    await _load();
  }

  Future<void> addHabit(Habit habit) async {
    await _repo.add(habit);
    await _load();
  }

  Future<void> updateHabit(Habit habit) async {
    await _repo.update(habit);
    await _load();
  }

  Future<void> removeHabit(String id) async {
    await _repo.remove(id);
    await _load();
  }
}

final habitsNotifierProvider = StateNotifierProvider<HabitsNotifier, List<Habit>>((ref) {
  final repo = ref.watch(habitsRepositoryProvider);
  return HabitsNotifier(repo);
});
