import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SoundSelectScreen extends ConsumerStatefulWidget {
  final String id;
  const SoundSelectScreen({super.key, required this.id});

  @override
  ConsumerState<SoundSelectScreen> createState() => _SoundSelectScreenState();
}

class _SoundSelectScreenState extends ConsumerState<SoundSelectScreen> {
  String _selected = 'Zimbot';

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    String tr(String s) {
      if (code == 'ru') {
        if (s == 'Sound') return 'Звук';
        if (s == 'Done') return 'Готово';
      }
      if (code == 'kk') {
        if (s == 'Sound') return 'Дыбыс';
        if (s == 'Done') return 'Дайын';
      }
      return s;
    }

    final items = ['Zimbot', 'Drop', 'DingDong', 'Pup', 'Rhodesmas', 'SchoolDays'];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back_rounded)),
        title: Text(tr('Sound')),
        actions: [TextButton(onPressed: () => context.pop<String>(_selected), child: Text(tr('Done')))],
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, i) {
          final name = items[i];
          final selected = name == _selected;
          return ListTile(
            onTap: () => setState(() => _selected = name),
            title: Text(name),
            trailing: selected ? const Icon(Icons.check_rounded) : null,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemCount: items.length,
      ),
    );
  }
}
