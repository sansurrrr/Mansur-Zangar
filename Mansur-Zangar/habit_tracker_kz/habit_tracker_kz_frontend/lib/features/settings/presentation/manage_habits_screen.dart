import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_tracker_kz/features/habits/application/habits_provider.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';
import 'package:habit_tracker_kz/l10n/gen/app_localizations.dart';

class ManageHabitsScreen extends ConsumerWidget {
  const ManageHabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitsNotifierProvider);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.manageHabitsTitle)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: habits.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final h = habits[index];
          return ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            tileColor: Theme.of(context).cardColor,
            title: Text(h.title),
            subtitle: Text('${l10n.streak}: ${h.streak} • ${l10n.progress}: ${(h.progress * 100).toStringAsFixed(0)}%'),
            trailing: PopupMenuButton<String>(
              onSelected: (v) async {
                if (v == 'edit') {
                  final edited = await _showHabitDialog(context, existing: h);
                  if (edited != null) {
                    await ref.read(habitsNotifierProvider.notifier).updateHabit(edited);
                  }
                } else if (v == 'delete') {
                  await ref.read(habitsNotifierProvider.notifier).removeHabit(h.id);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
                PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final created = await _showHabitDialog(context);
          if (created != null) {
            await ref.read(habitsNotifierProvider.notifier).addHabit(created);
          }
        },
        label: Text(l10n.add),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

Future<Habit?> _showHabitDialog(BuildContext context, {Habit? existing}) async {
  final titleCtrl = TextEditingController(text: existing?.title ?? '');
  final streakCtrl = TextEditingController(text: existing?.streak.toString() ?? '0');
  double progress = existing?.progress ?? 0.0;
  final formKey = GlobalKey<FormState>();
  final l10n = AppLocalizations.of(context)!;
  final result = await showDialog<Habit>(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: Text(existing == null ? l10n.add : l10n.edit),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleCtrl,
                decoration: InputDecoration(labelText: l10n.title),
                validator: (v) => (v == null || v.trim().isEmpty) ? ' ' : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: streakCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l10n.streak),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(l10n.progress),
                  Expanded(
                    child: StatefulBuilder(
                      builder: (context, setState) {
                        return Slider(
                          value: progress,
                          onChanged: (v) => setState(() => progress = v),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              final id = existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString();
              final streak = int.tryParse(streakCtrl.text) ?? 0;
              Navigator.of(ctx).pop(Habit(id: id, title: titleCtrl.text.trim(), streak: streak, progress: progress));
            },
            child: Text(existing == null ? l10n.add : l10n.save),
          ),
        ],
      );
    },
  );
  return result;
}
