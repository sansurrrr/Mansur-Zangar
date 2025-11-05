import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_tracker_kz/features/settings/application/settings_provider.dart';
import 'package:habit_tracker_kz/l10n/gen/app_localizations.dart';
import 'package:habit_tracker_kz/l10n/localization_extensions.dart';
import 'package:habit_tracker_kz/core/providers/auth_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> with SingleTickerProviderStateMixin {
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
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.settingsTitle)),
        body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.appearance, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.theme),
                    subtitle: Text(switch (settings.themeMode) { ThemeMode.light => l10n.themeLight, ThemeMode.dark => l10n.themeDark, _ => l10n.themeSystem }),
                    trailing: DropdownButton<ThemeMode>(
                      value: settings.themeMode,
                      onChanged: (v) { if (v != null) notifier.setThemeMode(v); },
                      items: [
                        DropdownMenuItem(value: ThemeMode.system, child: Text(l10n.themeSystem)),
                        DropdownMenuItem(value: ThemeMode.light, child: Text(l10n.themeLight)),
                        DropdownMenuItem(value: ThemeMode.dark, child: Text(l10n.themeDark)),
                      ],
                    ),
                  ),
                  const Divider(height: 16),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.language),
                    subtitle: Text(
                      () {
                        final code = settings.locale?.languageCode;
                        if (code == 'en') return l10n.languageEnglishLabel;
                        if (code == 'kk') return l10n.languageKazakhLabel;
                        if (code == 'ru') return l10n.languageRussianLabel;
                        return l10n.languageSystemLabel;
                      }(),
                    ),
                    trailing: DropdownButton<Locale?>(
                      value: settings.locale,
                      onChanged: (v) => notifier.setLocale(v),
                      items: [
                        DropdownMenuItem<Locale?>(value: null, child: Text(l10n.languageSystemLabel)),
                        DropdownMenuItem<Locale?>(value: const Locale('en'), child: Text(l10n.languageEnglishLabel)),
                        DropdownMenuItem<Locale?>(value: const Locale('kk'), child: Text(l10n.languageKazakhLabel)),
                        DropdownMenuItem<Locale?>(value: const Locale('ru'), child: Text(l10n.languageRussianLabel)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.notifications, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.timeOfDay),
                    subtitle: Text(MaterialLocalizations.of(context).formatTimeOfDay(settings.dayStart)),
                    trailing: const Icon(Icons.access_time_rounded),
                    onTap: () async {
                      final picked = await showTimePicker(context: context, initialTime: settings.dayStart);
                      if (picked != null) {
                        await notifier.setDayStart(picked);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Аккаунт', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.logout, color: Colors.red),
                    title: const Text('Выйти', style: TextStyle(color: Colors.red)),
                    onTap: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Выход'),
                          content: const Text('Вы уверены, что хотите выйти?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: const Text('Отмена'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              child: const Text('Выйти', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                      
                      if (confirmed == true && mounted) {
                        final authService = ref.read(authServiceProvider);
                        await authService.signOut();
                        if (mounted) {
                          context.go('/');
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }
}
