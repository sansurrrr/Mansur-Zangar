import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_tracker_kz/features/habits/application/habits_provider.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';

class HabitEditScreen extends ConsumerStatefulWidget {
  final String id;
  const HabitEditScreen({super.key, required this.id});

  @override
  ConsumerState<HabitEditScreen> createState() => _HabitEditScreenState();
}

class _HabitEditScreenState extends ConsumerState<HabitEditScreen> {
  final _goalCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  double? _goalValue;
  String _goalUnit = 'count';
  HabitFrequency _frequency = HabitFrequency.daily;
  List<int> _days = const [1, 2, 3, 4, 5, 6, 7];
  int? _iconCodePoint;
  int? _colorValue;
  String? _sound; // removed from UI for now

  @override
  void initState() {
    super.initState();
    final h = ref.read(habitsNotifierProvider).firstWhere((e) => e.id == widget.id);
    _goalValue = h.goalValue ?? 1;
    _goalUnit = h.goalUnit ?? 'count';
    _frequency = h.frequency ?? HabitFrequency.daily;
    _days = h.daysOfWeek ?? [1, 2, 3, 4, 5, 6, 7];
    _iconCodePoint = h.iconCodePoint;
    _colorValue = h.colorValue;
    _sound = h.sound;
    _goalCtrl.text = (_goalValue ?? 1).toStringAsFixed(0);
    _notesCtrl.text = h.notes ?? '';
  }

  @override
  void dispose() {
    _goalCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  String _tr(String s, String code) {
    if (code == 'ru') {
      switch (s) {
        case 'Save':
          return 'Сохранить';
        case 'Goal (count)':
          return 'Цель (кол-во)';
        case 'Frequency':
          return 'Частота';
        case 'Icon':
          return 'Иконка';
        case 'Add Notes here':
          return 'Добавьте заметки';
        case 'Daily':
          return 'Ежедневно';
        case 'Weekly':
          return 'Еженедельно';
        case 'Monthly':
          return 'Ежемесячно';
        case 'Count':
          return 'Кол-во';
      }
    }
    if (code == 'kk') {
      switch (s) {
        case 'Save':
          return 'Сақтау';
        case 'Goal (count)':
          return 'Мақсат (саны)';
        case 'Frequency':
          return 'Жиілік';
        case 'Icon':
          return 'Иконка';
        case 'Add Notes here':
          return 'Ескертпе жазыңыз';
        case 'Daily':
          return 'Күн сайын';
        case 'Weekly':
          return 'Апта сайын';
        case 'Monthly':
          return 'Ай сайын';
        case 'Count':
          return 'Саны';
      }
    }
    return s;
  }

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final h = ref.watch(habitsNotifierProvider).firstWhere((e) => e.id == widget.id);
    final scheme = Theme.of(context).colorScheme;

    Future<void> save() async {
      final updated = h.copyWith(
        goalValue: double.tryParse(_goalCtrl.text) ?? _goalValue ?? 1,
        goalUnit: _goalUnit,
        frequency: _frequency,
        daysOfWeek: _days,
        iconCodePoint: _iconCodePoint,
        colorValue: _colorValue,
        sound: _sound,
        notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      );
      await ref.read(habitsNotifierProvider.notifier).updateHabit(updated);
      if (!mounted) return;
      context.go('/home');
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back_rounded)),
        title: Text(h.title),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(_tr('Goal (count)', code)),
            const SizedBox(height: 6),
            TextField(
              controller: _goalCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                filled: true,
                fillColor: scheme.surfaceContainerHighest,
                suffixText: _tr('Count', code),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
            const SizedBox(height: 12),
            Text(_tr('Frequency', code)),
            const SizedBox(height: 6),
            InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () async {
                final result = await context.push<Map<String, dynamic>>('/habit/${h.id}/schedule', extra: {
                  'frequency': _frequency,
                  'days': _days,
                });
                if (result != null) {
                  setState(() {
                    _frequency = result['frequency'] as HabitFrequency;
                    _days = (result['days'] as List).cast<int>();
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _frequency == HabitFrequency.daily
                            ? _tr('Daily', code)
                            : _frequency == HabitFrequency.weekly
                                ? _tr('Weekly', code)
                                : _tr('Monthly', code),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: _CircleAction(
                label: _tr('Icon', code),
                child: GestureDetector(
                  onTap: () async {
                    final cp = await context.push<int>('/habit/${h.id}/icon');
                    if (cp != null) setState(() => _iconCodePoint = cp);
                  },
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    child: Icon(
                      _iconCodePoint != null ? IconData(_iconCodePoint!, fontFamily: 'MaterialIcons') : Icons.apps_rounded,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _notesCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: _tr('Add Notes here', code),
                filled: true,
                fillColor: scheme.surfaceContainerHighest,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: save,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              child: Text(_tr('Save', code)),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final String label;
  final Widget child;
  const _CircleAction({required this.label, required this.child});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 24, backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest, child: child),
        const SizedBox(height: 8),
        Text(label),
      ],
    );
  }
}
