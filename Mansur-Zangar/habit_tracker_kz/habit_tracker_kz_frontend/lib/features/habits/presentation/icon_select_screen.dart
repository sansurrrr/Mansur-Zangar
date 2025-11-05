import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class IconSelectScreen extends ConsumerWidget {
  final String id;
  const IconSelectScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = Localizations.localeOf(context).languageCode;
    String tr(String s) {
      if (code == 'ru') return s == 'Select Icon' ? 'Выберите иконку' : s;
      if (code == 'kk') return s == 'Select Icon' ? 'Иконканы таңдаңыз' : s;
      return s;
    }

    final icons = <IconData>[
      Icons.piano_rounded,
      Icons.mic_rounded,
      Icons.brush_rounded,
      Icons.school_rounded,
      Icons.self_improvement_rounded,
      Icons.favorite_rounded,
      Icons.family_restroom_rounded,
      Icons.card_giftcard_rounded,
      Icons.edit_note_rounded,
      Icons.emoji_emotions_rounded,
      Icons.nightlight_round,
      Icons.bedtime_rounded,
      Icons.local_drink_rounded,
      Icons.eco_rounded,
      Icons.no_food_rounded,
      Icons.menu_book_rounded,
      Icons.spa_rounded,
      Icons.check_circle_rounded,
      Icons.fitness_center_rounded,
      Icons.directions_walk_rounded,
      Icons.directions_run_rounded,
      Icons.accessibility_new_rounded,
      Icons.music_note_rounded,
      Icons.translate_rounded,
      Icons.code_rounded,
      Icons.cleaning_services_rounded,
      Icons.local_laundry_service_rounded,
      Icons.restaurant_rounded,
      Icons.notes_rounded,
      Icons.checklist_rounded,
      Icons.play_circle_fill_rounded,
      Icons.sports_soccer_rounded,
      Icons.pool_rounded,
      Icons.directions_bike_rounded,
      Icons.yard_rounded,
      Icons.local_florist_rounded,
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back_rounded)),
        title: Text(tr('Select Icon')),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: icons.length,
        itemBuilder: (context, i) => InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => context.pop<int>(icons[i].codePoint),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            child: Icon(icons[i], color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}
