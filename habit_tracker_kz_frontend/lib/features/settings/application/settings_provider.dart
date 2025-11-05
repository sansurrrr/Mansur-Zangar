import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  final ThemeMode themeMode;
  final Locale? locale; // null => system
  final TimeOfDay dayStart; // Time of Day
  final bool smartAlerts;

  const AppSettings({
    required this.themeMode,
    required this.locale,
    required this.dayStart,
    required this.smartAlerts,
  });

  AppSettings copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    TimeOfDay? dayStart,
    bool? smartAlerts,
  }) => AppSettings(
        themeMode: themeMode ?? this.themeMode,
        locale: locale ?? this.locale,
        dayStart: dayStart ?? this.dayStart,
        smartAlerts: smartAlerts ?? this.smartAlerts,
      );
}

class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier() : super(const AppSettings(
    themeMode: ThemeMode.system,
    locale: null,
    dayStart: TimeOfDay(hour: 4, minute: 0),
    smartAlerts: false,
  )) {
    _load();
  }

  static const _kTheme = 'settings.theme_mode';
  static const _kLocale = 'settings.locale'; // 'en','ru','kk',''
  static const _kDayStart = 'settings.day_start'; // HH:mm
  static const _kSmart = 'settings.smart_alerts';

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    final themeStr = sp.getString(_kTheme);
    final theme = switch (themeStr) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    final localeCode = sp.getString(_kLocale);
    final locale = (localeCode == null || localeCode.isEmpty) ? null : Locale(localeCode);
    final dayStr = sp.getString(_kDayStart) ?? '04:00';
    final parts = dayStr.split(':');
    final hour = int.tryParse(parts.elementAt(0)) ?? 4;
    final minute = int.tryParse(parts.elementAt(1)) ?? 0;
    final smart = sp.getBool(_kSmart) ?? false;
    state = AppSettings(
      themeMode: theme,
      locale: locale,
      dayStart: TimeOfDay(hour: hour, minute: minute),
      smartAlerts: smart,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kTheme, switch (mode) { ThemeMode.light => 'light', ThemeMode.dark => 'dark', _ => 'system' });
  }

  Future<void> setLocale(Locale? locale) async {
    // Build explicitly to allow setting locale to null (system)
    state = AppSettings(
      themeMode: state.themeMode,
      locale: locale,
      dayStart: state.dayStart,
      smartAlerts: state.smartAlerts,
    );
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kLocale, locale?.languageCode ?? '');
  }

  Future<void> setDayStart(TimeOfDay tod) async {
    state = state.copyWith(dayStart: tod);
    final sp = await SharedPreferences.getInstance();
    final hh = tod.hour.toString().padLeft(2, '0');
    final mm = tod.minute.toString().padLeft(2, '0');
    await sp.setString(_kDayStart, '$hh:$mm');
  }

  Future<void> setSmartAlerts(bool value) async {
    state = state.copyWith(smartAlerts: value);
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_kSmart, value);
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings>((ref) => SettingsNotifier());
