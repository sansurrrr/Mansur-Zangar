import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';

class ScheduleScreen extends ConsumerStatefulWidget {
  final String id;
  const ScheduleScreen({super.key, required this.id});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen> {
  HabitFrequency _frequency = HabitFrequency.daily;
  List<int> _days = [1, 2, 3, 4, 5, 6, 7];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
    if (extra != null) {
      _frequency = extra['frequency'] as HabitFrequency? ?? HabitFrequency.daily;
      _days = (extra['days'] as List?)?.cast<int>() ?? [1, 2, 3, 4, 5, 6, 7];
    }
  }

  String _tr(String s, String code) {
    if (code == 'ru') {
      switch (s) {
        case 'Schedule':
          return 'Расписание';
        case 'Done':
          return 'Готово';
        case 'I want to repeat this habit':
          return 'Хочу повторять эту привычку';
        case 'Daily':
          return 'Ежедневно';
        case 'Weekly':
          return 'Еженедельно';
        case 'Monthly':
          return 'Ежемесячно';
        case 'On these days':
          return 'В эти дни';
        case 'Add Time':
          return 'Добавить время';
        case 'How Reminders Work':
          return 'Как работают напоминания';
      }
    }
    if (code == 'kk') {
      switch (s) {
        case 'Schedule':
          return 'Кесте';
        case 'Done':
          return 'Дайын';
        case 'I want to repeat this habit':
          return 'Бұл әдетті қайталағым келеді';
        case 'Daily':
          return 'Күн сайын';
        case 'Weekly':
          return 'Апта сайын';
        case 'Monthly':
          return 'Ай сайын';
        case 'On these days':
          return 'Осы күндерде';
        case 'Add Time':
          return 'Уақыт қосу';
        case 'How Reminders Work':
          return 'Ескерткіштер қалай жұмыс істейді';
      }
    }
    return s;
  }

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final scheme = Theme.of(context).colorScheme;

    void submit() {
      context.go('/home');
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back_rounded)),
        title: Text(_tr('Schedule', code)),
        actions: [TextButton(onPressed: submit, child: Text(_tr('Done', code)))],
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(16)),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(_tr('I want to repeat this habit', code), textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _Choice(
                      label: _tr('Daily', code),
                      selected: _frequency == HabitFrequency.daily,
                      onTap: () => setState(() => _frequency = HabitFrequency.daily),
                    ),
                    _Choice(
                      label: _tr('Weekly', code),
                      selected: _frequency == HabitFrequency.weekly,
                      onTap: () => setState(() => _frequency = HabitFrequency.weekly),
                    ),
                    _Choice(
                      label: _tr('Monthly', code),
                      selected: _frequency == HabitFrequency.monthly,
                      onTap: () => setState(() => _frequency = HabitFrequency.monthly),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(16)),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(_tr('On these days', code), style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (int d = 1; d <= 7; d++)
                      ChoiceChip(
                        label: Text(['M', 'T', 'W', 'T', 'F', 'S', 'S'][d - 1]),
                        selected: _days.contains(d),
                        onSelected: (v) => setState(() {
                          if (v) {
                            _days = {..._days, d}.toList()..sort();
                          } else {
                            _days = _days.where((e) => e != d).toList();
                          }
                        }),
                      ),
                  ],
                ),
              ],
            ),
          ),
          // Extra tiles removed per requirements
        ],
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _Choice({required this.label, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: selected ? scheme.primary.withValues(alpha: 0.15) : scheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: selected ? scheme.primary : scheme.outlineVariant),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.circle, size: 10, color: selected ? scheme.primary : scheme.outline),
              const SizedBox(width: 8),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
