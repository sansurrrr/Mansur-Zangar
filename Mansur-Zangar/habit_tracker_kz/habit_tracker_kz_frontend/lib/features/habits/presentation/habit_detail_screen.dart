import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_tracker_kz/features/habits/application/habits_provider.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';

class HabitDetailScreen extends ConsumerWidget {
  final String id;
  const HabitDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitsNotifierProvider);
    final h = habits.firstWhere((e) => e.id == id, orElse: () => Habit(id: id, title: 'Habit', streak: 0, progress: 0));
    final scheme = Theme.of(context).colorScheme;
    final color = h.colorValue != null ? Color(h.colorValue!) : scheme.primary;
    final icon = h.iconCodePoint != null ? IconData(h.iconCodePoint!, fontFamily: 'MaterialIcons') : Icons.check_rounded;
    final progress = h.progress.clamp(0.0, 1.0);
    final step = (h.goalValue == null || h.goalValue == 0) ? 1.0 : (1.0 / h.goalValue!.clamp(1, 1000000));
    final code = Localizations.localeOf(context).languageCode;

    Future<void> setProgress(double v) async {
      final updated = h.copyWith(progress: v.clamp(0.0, 1.0));
      await ref.read(habitsNotifierProvider.notifier).updateHabit(updated);
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        title: Text(h.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert_rounded),
            onPressed: () => context.push('/habit/${h.id}/edit'),
          ),
        ],
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 8),
              Text(_tr('Today', code), style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 16),
              SizedBox(
                width: 220,
                height: 220,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 450),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(value: 1, strokeWidth: 14, color: scheme.surfaceContainerHighest),
                        CircularProgressIndicator(value: value, strokeWidth: 14, color: color, backgroundColor: Colors.transparent),
                        Text('${(progress * (h.goalValue ?? 1)).round()}/${h.goalValue?.round() ?? 1}', style: Theme.of(context).textTheme.headlineSmall),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FilledButton.tonal(
                    style: FilledButton.styleFrom(shape: const CircleBorder(), padding: const EdgeInsets.all(18)),
                    onPressed: () => setProgress((progress - step).clamp(0.0, 1.0)),
                    child: const Icon(Icons.remove_rounded),
                  ),
                  CircleAvatar(radius: 26, backgroundColor: scheme.surfaceContainerHighest, child: Icon(icon, color: color)),
                  FilledButton.tonal(
                    style: FilledButton.styleFrom(shape: const CircleBorder(), padding: const EdgeInsets.all(18)),
                    onPressed: () => setProgress((progress + step).clamp(0.0, 1.0)),
                    child: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () async {
                  await setProgress(1.0);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(_tr('Completed', code))),
                  );
                  if (context.mounted) context.pop();
                },
                child: Text(_tr('I did it!', code)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _tr(String s, String code) {
  if (code == 'ru') {
    switch (s) {
      case 'Today':
        return 'Сегодня';
      case 'I did it!':
        return 'Готово!';
      case 'Completed':
        return 'Завершено';
    }
  }
  if (code == 'kk') {
    switch (s) {
      case 'Today':
        return 'Бүгін';
      case 'I did it!':
        return 'Орындадым!';
      case 'Completed':
        return 'Аяқталды';
    }
  }
  return s;
}
