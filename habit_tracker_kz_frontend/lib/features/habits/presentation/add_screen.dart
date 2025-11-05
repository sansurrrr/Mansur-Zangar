import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_tracker_kz/features/habits/application/habits_provider.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';
import 'package:habit_tracker_kz/l10n/gen/app_localizations.dart';

class AddScreen extends ConsumerStatefulWidget {
  const AddScreen({super.key});

  @override
  ConsumerState<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends ConsumerState<AddScreen> with SingleTickerProviderStateMixin {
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
    final sections = <String, List<_Template>>{
      'Hobbies': [
        _Template('Play instrument', Icons.piano_rounded, Colors.purple),
        _Template('Sing', Icons.mic_rounded, Colors.pink),
        _Template('Draw', Icons.brush_rounded, Colors.deepOrange),
        _Template('Practice', Icons.school_rounded, Colors.indigo),
        _Template('Pray', Icons.self_improvement_rounded, Colors.teal),
      ],
      'Grateful': [
        _Template('Love', Icons.favorite_rounded, Colors.redAccent),
        _Template('Family time', Icons.family_restroom_rounded, Colors.blueGrey),
        _Template('Gift', Icons.card_giftcard_rounded, Colors.amber),
        _Template('Write', Icons.edit_note_rounded, Colors.orange),
        _Template('Be thankful', Icons.emoji_emotions_rounded, Colors.green),
      ],
      'Healthfullnes': [
        _Template('Hydrate', Icons.local_drink_rounded, Colors.blue),
        _Template('Eat Fruits', Icons.local_grocery_store_rounded, Colors.red),
        _Template('Eat Veggies', Icons.eco_rounded, Colors.green),
        _Template('No Sugar', Icons.no_food_rounded, Colors.deepPurple),
        _Template('Sleep More', Icons.bedtime_rounded, Colors.blueGrey),
      ],
      'Mindfullness': [
        _Template('Breath', Icons.air_rounded, Colors.cyan),
        _Template('Meditate', Icons.self_improvement_rounded, Colors.purple),
        _Template('Visualize', Icons.visibility_rounded, Colors.indigo),
        _Template('Read', Icons.menu_book_rounded, Colors.orange),
        _Template('Relax', Icons.spa_rounded, Colors.teal),
      ],
      'Fitness': [
        _Template('Walk', Icons.directions_walk_rounded, Colors.green),
        _Template('Stretch', Icons.accessibility_new_rounded, Colors.deepOrange),
        _Template('Exercise', Icons.fitness_center_rounded, Colors.blueGrey),
        _Template('Run', Icons.directions_run_rounded, Colors.redAccent),
        _Template('Stand', Icons.accessibility_rounded, Colors.brown),
      ],
    };

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.go('/home'),
            icon: const Icon(Icons.arrow_back_rounded),
            tooltip: 'Назад',
          ),
          title: Text(l10n.navAdd),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FilledButton.icon(
                onPressed: () => context.push('/add/custom'),
                icon: const Icon(Icons.add),
                label: Text(_tr('Create Custom Habit', code)),
              ),
              const SizedBox(height: 16),
              for (final entry in sections.entries) ...[
                Text(_tr(entry.key, code), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                _TemplateWrap(
                  items: entry.value,
                  tr: (s) => _tr(s, code),
                  onTapTemplate: (t) async {
                    final habit = Habit(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: _tr(t.title, code),
                      streak: 0,
                      progress: 0,
                      colorValue: t.color.toARGB32(),
                      iconCodePoint: t.icon.codePoint,
                    );
                    await ref.read(habitsNotifierProvider.notifier).addHabit(habit);
                    if (!context.mounted) return;
                    // Open edit screen for further customization
                    // ignore: use_build_context_synchronously
                    context.push('/habit/${habit.id}/edit');
                  },
                ),
                const SizedBox(height: 16),
              ],
            ],
          ),
          ),
        ),
      ),
    );
  }
}

class _TemplateWrap extends StatelessWidget {
  final List<_Template> items;
  final String Function(String) tr;
  final void Function(_Template) onTapTemplate;
  const _TemplateWrap({required this.items, required this.tr, required this.onTapTemplate});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final horizontal = 16.0;
    final spacing = 12.0;
    final itemWidth = (width - horizontal * 2 - spacing * 2) / 3;
    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        for (int i = 0; i < items.length; i++)
          SizedBox(
            width: itemWidth,
            child: _TemplateCard(
              title: tr(items[i].title),
              icon: items[i].icon,
              color: items[i].color,
              onTap: () => onTapTemplate(items[i]),
            ),
          ),
      ],
    );
  }
}

String _tr(String s, String code) {
  if (code == 'ru') {
    switch (s) {
      // Sections
      case 'Hobbies':
        return 'Хобби';
      case 'Grateful':
        return 'Благодарность';
      case 'Healthfullnes':
        return 'Здоровье';
      case 'Mindfullness':
        return 'Осознанность';
      case 'Fitness':
        return 'Фитнес';
      // Items
      case 'Play instrument':
        return 'Играть на инструменте';
      case 'Sing':
        return 'Петь';
      case 'Draw':
        return 'Рисовать';
      case 'Practice':
        return 'Практиковаться';
      case 'Pray':
        return 'Молиться';
      case 'Love':
        return 'Любовь';
      case 'Family time':
        return 'Время с семьёй';
      case 'Gift':
        return 'Подарок';
      case 'Write':
        return 'Писать';
      case 'Be thankful':
        return 'Быть благодарным';
      case 'Hydrate':
        return 'Пить воду';
      case 'Eat Fruits':
        return 'Есть фрукты';
      case 'Eat Veggies':
        return 'Есть овощи';
      case 'No Sugar':
        return 'Без сахара';
      case 'Sleep More':
        return 'Больше спать';
      case 'Breath':
        return 'Дыхание';
      case 'Meditate':
        return 'Медитация';
      case 'Visualize':
        return 'Визуализировать';
      case 'Read':
        return 'Читать';
      case 'Relax':
        return 'Отдыхать';
      case 'Walk':
        return 'Ходить';
      case 'Stretch':
        return 'Растяжка';
      case 'Exercise':
        return 'Упражнения';
      case 'Run':
        return 'Бег';
      case 'Stand':
        return 'Стоять';
    }
  }
  if (code == 'kk') {
    switch (s) {
      // Sections
      case 'Hobbies':
        return 'Хоббилер';
      case 'Grateful':
        return 'Алғыс';
      case 'Healthfullnes':
        return 'Денсаулық';
      case 'Mindfullness':
        return 'Саналық';
      case 'Fitness':
        return 'Фитнес';
      case 'Create Custom Habit':
        return 'Өз әдетіңді жасау';
      // Items
      case 'Play instrument':
        return 'Аспапта ойнау';
      case 'Sing':
        return 'Ән айту';
      case 'Draw':
        return 'Сурет салу';
      case 'Practice':
        return 'Тәжірибе жасау';
      case 'Pray':
        return 'Дұға ету';
      case 'Love':
        return 'Махаббат';
      case 'Family time':
        return 'Отбасымен уақыт';
      case 'Gift':
        return 'Сыйлық';
      case 'Write':
        return 'Жазу';
      case 'Be thankful':
        return 'Алғыс айту';
      case 'Hydrate':
        return 'Су ішу';
      case 'Eat Fruits':
        return 'Жеміс жеу';
      case 'Eat Veggies':
        return 'Көкөніс жеу';
      case 'No Sugar':
        return 'Қантсыз';
      case 'Sleep More':
        return 'Көбірек ұйықтау';
      case 'Breath':
        return 'Дем алу';
      case 'Meditate':
        return 'Медитация';
      case 'Visualize':
        return 'Көз алдына елестету';
      case 'Read':
        return 'Оқу';
      case 'Relax':
        return 'Босаңсу';
      case 'Walk':
        return 'Жүру';
      case 'Stretch':
        return 'Созылу';
      case 'Exercise':
        return 'Жаттығу';
      case 'Run':
        return 'Жүгіру';
      case 'Stand':
        return 'Тұру';
    }
  }
  return s;
}

class _Template {
  final String title;
  final IconData icon;
  final Color color;
  _Template(this.title, this.icon, this.color);
}

class _TemplateCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _TemplateCard({required this.title, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.2)),
        ),
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 110,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
