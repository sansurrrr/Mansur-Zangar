import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_tracker_kz/features/habits/application/habits_provider.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';
import 'package:habit_tracker_kz/l10n/gen/app_localizations.dart';

class _CircularProgressRing extends StatelessWidget {
  final double size;
  final double stroke;
  final double progress; // 0..1
  final Color color;
  final Color background;

  const _CircularProgressRing({
    required this.size,
    required this.stroke,
    required this.progress,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    final s = size;
    final st = stroke;
    final p = progress;
    final c = color;
    final bg = background;
    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: 1.0,
            strokeWidth: st,
            color: bg,
          ),
          CircularProgressIndicator(
            value: p,
            strokeWidth: st,
            color: c,
            backgroundColor: Colors.transparent,
          ),
          Icon(
            Icons.check_rounded,
            size: s * 0.28,
            color: c,
          ),
        ],
      ),
    );
  }

}

String _tr(String s, String code) {
  if (code == 'ru') {
    switch (s) {
      case 'Today':
        return 'Сегодня';
      case 'Delete habit?':
        return 'Удалить привычку?';
      case 'Cancel':
        return 'Отмена';
      case 'Delete':
        return 'Удалить';
    }
  }
  if (code == 'kk') {
    switch (s) {
      case 'Today':
        return 'Бүгін';
      case 'Delete habit?':
        return 'Әдетті жою?';
      case 'Cancel':
        return 'Бас тарту';
      case 'Delete':
        return 'Жою';
    }
  }
  return s;
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final habits = ref.watch(habitsNotifierProvider);
    final l10n = AppLocalizations.of(context)!;
    final code = Localizations.localeOf(context).languageCode;
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(icon: const Icon(Icons.chevron_left_rounded), onPressed: () {}),
          title: Text(_tr('Today', code)),
          centerTitle: true,
          actions: [IconButton(icon: const Icon(Icons.chevron_right_rounded), onPressed: () {})],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: habits.length,
          itemBuilder: (context, index) {
            final Habit h = habits[index];
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              builder: (context, t, child) => Opacity(opacity: t, child: child),
              child: _HabitCard(
                habit: h,
                onTap: () => context.go('/habit/${h.id}'),
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
            );
          },
        ),
        ),
      ),
    );
  }
}

Future<Habit?> _showHabitDialog(BuildContext context, {Habit? existing}) async {
  final titleCtrl = TextEditingController(text: existing?.title ?? '');
  final streakCtrl = TextEditingController(text: existing?.streak.toString() ?? '0');
  double progress = existing?.progress ?? 0.0;
  final formKey = GlobalKey<FormState>();
  final result = await showDialog<Habit>(
    context: context,
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx)!;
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
class _HabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onTap;
  final Color color;
  const _HabitCard({required this.habit, required this.onTap, required this.color});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final icon = habit.iconCodePoint != null ? IconData(habit.iconCodePoint!, fontFamily: 'MaterialIcons') : Icons.check_circle_rounded;
    final percent = (habit.progress * 100).clamp(0, 100).toStringAsFixed(0);
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      onLongPress: () async {
        final code = Localizations.localeOf(context).languageCode;
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(_tr('Delete habit?', code)),
            actions: [
              TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(_tr('Cancel', code))),
              FilledButton.tonal(onPressed: () => Navigator.of(ctx).pop(true), child: Text(_tr('Delete', code))),
            ],
          ),
        );
        if (confirmed == true) {
          final ref = ProviderScope.containerOf(context, listen: false).read;
          await ref(habitsNotifierProvider.notifier).removeHabit(habit.id);
        }
      },
      child: Container(
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 1),
                Text('$percent %', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant)),
              ],
            ),
            const SizedBox(height: 6),
            Expanded(
              child: Center(
                child: CircleAvatar(
                  radius: 28,
                  backgroundColor: scheme.surface,
                  child: Icon(icon, color: scheme.primary),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(habit.title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 2),
            Text('${habit.streak}', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}
