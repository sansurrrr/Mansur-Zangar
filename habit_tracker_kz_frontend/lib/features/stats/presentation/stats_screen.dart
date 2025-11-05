import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_tracker_kz/features/stats/application/stats_provider.dart';
import 'package:habit_tracker_kz/l10n/gen/app_localizations.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> with SingleTickerProviderStateMixin {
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
    final l10n = AppLocalizations.of(context)!;
    final code = Localizations.localeOf(context).languageCode;
    final stats = ref.watch(statsNotifierProvider);

    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        appBar: AppBar(title: Text(_tr('Statistics', code))),
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<StatsPeriod>(
              segments: [
                ButtonSegment(value: StatsPeriod.today, label: Text(_tr('Today', code))),
                ButtonSegment(value: StatsPeriod.week, label: Text(_tr('Week', code))),
                ButtonSegment(value: StatsPeriod.month, label: Text(_tr('Month', code))),
                ButtonSegment(value: StatsPeriod.all, label: Text(_tr('All', code))),
              ],
              selected: {stats.period},
              onSelectionChanged: (s) => ref.read(statsNotifierProvider.notifier).setPeriod(s.first),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatCard(label: _tr('Total', code), value: '${stats.total}', color: scheme.primaryContainer, onColor: scheme.onPrimaryContainer),
                const SizedBox(width: 12),
                _StatCard(label: _tr('Completed', code), value: '${stats.completed}', color: scheme.tertiaryContainer, onColor: scheme.onTertiaryContainer),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatCard(label: _tr('In progress', code), value: '${stats.inProgress}', color: scheme.secondaryContainer, onColor: scheme.onSecondaryContainer),
                const SizedBox(width: 12),
                _StatCard(label: _tr('Not started', code), value: '${stats.notStarted}', color: Theme.of(context).colorScheme.surfaceContainerHighest, onColor: scheme.onSurface),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              color: Theme.of(context).cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_tr('Weekly progress', code), style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    _WeeklyBarChart(values: stats.weeklyBars),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              color: Theme.of(context).cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_tr('Average progress', code), style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 100,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(value: 1, strokeWidth: 12, color: scheme.surfaceContainerHighest),
                              CircularProgressIndicator(value: stats.avgProgress, strokeWidth: 12, color: scheme.primary, backgroundColor: Colors.transparent),
                              Text('${(stats.avgProgress * 100).toStringAsFixed(0)}%', style: textTheme.titleMedium, textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${_tr('Habits completed', code)}: ${stats.completed} / ${stats.total}')
                              ,
                              const SizedBox(height: 6),
                              LinearProgressIndicator(value: stats.completionPercent, backgroundColor: scheme.surfaceContainerHighest),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(_tr('Current streaks', code), style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            _HorizontalList(
              children: [
                for (final h in stats.topStreaks)
                  _MiniTile(title: h.title, subtitle: '${_tr('Streak', code)}: ${h.streak}', leading: const Icon(Icons.local_fire_department_rounded, color: Colors.orange)),
              ],
            ),
            const SizedBox(height: 12),
            Text(_tr('Top habits', code), style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            _HorizontalList(
              children: [
                for (final h in stats.topHabits)
                  _MiniTile(title: h.title, subtitle: '${_tr('Progress', code)}: ${(h.progress * 100).toStringAsFixed(0)}%', leading: const Icon(Icons.check_circle_rounded, color: Colors.green)),
              ],
            ),
            const SizedBox(height: 12),
            Text(_tr('Recent achievements', code), style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            _HorizontalList(
              children: [
                for (final h in stats.recentAchievements)
                  _MiniTile(title: h.title, subtitle: '100%', leading: const Icon(Icons.emoji_events_rounded, color: Colors.amber)),
              ],
            ),
          ],
        ),
        ),
      ),
    );
  }
}

class _WeeklyBarChart extends StatelessWidget {
  final List<double> values;
  const _WeeklyBarChart({required this.values});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 140,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (int i = 0; i < values.length; i++) ...[
            Expanded(
              child: LayoutBuilder(
                builder: (context, c) {
                  final h = values[i].clamp(0.0, 1.0) * (c.maxHeight - 24);
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height: h,
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(_weekdayLabel(context, i), style: Theme.of(context).textTheme.labelSmall),
                    ],
                  );
                },
              ),
            ),
            if (i != values.length - 1) const SizedBox(width: 8),
          ]
        ],
      ),
    );
  }

  String _weekdayLabel(BuildContext context, int index) {
    final code = Localizations.localeOf(context).languageCode;
    if (code == 'ru') {
      const ru = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
      return ru[index % 7];
    }
    if (code == 'kk') {
      const kk = ['Дс', 'Сс', 'Ср', 'Бс', 'Жм', 'Сб', 'Жс'];
      return kk[index % 7];
    }
    const en = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return en[index % 7];
  }
}

class _HorizontalList extends StatelessWidget {
  final List<Widget> children;
  const _HorizontalList({required this.children});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: children.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => children[i],
      ),
    );
  }
}

class _MiniTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget leading;
  const _MiniTile({required this.title, required this.subtitle, required this.leading});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color onColor;
  const _StatCard({required this.label, required this.value, required this.color, required this.onColor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        constraints: const BoxConstraints(minHeight: 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, textAlign: TextAlign.center, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: onColor)),
            const SizedBox(height: 6),
            Text(value, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: onColor, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

String _tr(String s, String code) {
  if (code == 'ru') {
    switch (s) {
      case 'Statistics':
        return 'Статистика';
      case 'Today':
        return 'Сегодня';
      case 'Week':
        return 'Неделя';
      case 'Month':
        return 'Месяц';
      case 'All':
        return 'Все';
      case 'Total':
        return 'Всего';
      case 'Completed':
        return 'Завершено';
      case 'In progress':
        return 'В процессе';
      case 'Not started':
        return 'Не начато';
      case 'Weekly progress':
        return 'Недельный прогресс';
      case 'Average progress':
        return 'Средний прогресс';
      case 'Habits completed':
        return 'Завершено привычек';
      case 'Current streaks':
        return 'Текущие серии';
      case 'Top habits':
        return 'Лучшие привычки';
      case 'Progress':
        return 'Прогресс';
      case 'Recent achievements':
        return 'Недавние достижения';
      case 'Streak':
        return 'Серия';
    }
  }
  if (code == 'kk') {
    switch (s) {
      case 'Statistics':
        return 'Статистика';
      case 'Today':
        return 'Бүгін';
      case 'Week':
        return 'Апта';
      case 'Month':
        return 'Ай';
      case 'All':
        return 'Барлығы';
      case 'Total':
        return 'Барлығы';
      case 'Completed':
        return 'Аяқталды';
      case 'In progress':
        return 'Үрдісте';
      case 'Not started':
        return 'Басталмаған';
      case 'Weekly progress':
        return 'Апталық прогресс';
      case 'Average progress':
        return 'Орташа прогресс';
      case 'Habits completed':
        return 'Аяқталған әдеттер';
      case 'Current streaks':
        return 'Ағымдағы сериялар';
      case 'Top habits':
        return 'Үздік әдеттер';
      case 'Progress':
        return 'Прогресс';
      case 'Recent achievements':
        return 'Жуырдағы жетістіктер';
      case 'Streak':
        return 'Серия';
    }
  }
  return s;
}
