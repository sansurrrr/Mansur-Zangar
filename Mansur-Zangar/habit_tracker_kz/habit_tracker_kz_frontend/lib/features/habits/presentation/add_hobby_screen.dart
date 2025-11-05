import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_tracker_kz/features/habits/application/habits_provider.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';
import 'package:habit_tracker_kz/l10n/gen/app_localizations.dart';

class AddHobbyScreen extends ConsumerStatefulWidget {
  const AddHobbyScreen({super.key});

  @override
  ConsumerState<AddHobbyScreen> createState() => _AddHobbyScreenState();
}

class _AddHobbyScreenState extends ConsumerState<AddHobbyScreen> {
  final _nameCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.addHobbyTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: InputDecoration(labelText: l10n.title),
                validator: (v) => (v == null || v.trim().isEmpty) ? ' ' : null,
                autofocus: true,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  final habit = Habit(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: _nameCtrl.text.trim(),
                    streak: 0,
                    progress: 0,
                    goalValue: null,
                    goalUnit: null,
                    frequency: HabitFrequency.daily,
                    daysOfWeek: [1, 2, 3, 4, 5, 6, 7],
                    times: [],
                    iconCodePoint: null,
                    colorValue: null,
                    sound: null,
                    notes: null,
                  );
                  await ref.read(habitsNotifierProvider.notifier).addHabit(habit);
                  if (!context.mounted) return;
                  // Open edit screen for further customization
                  // ignore: use_build_context_synchronously
                  context.push('/habit/${habit.id}/edit');
                },
                child: const Text('Create'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 
