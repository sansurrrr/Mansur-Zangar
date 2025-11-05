// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Трекер привычек';

  @override
  String get habits => 'Привычки';

  @override
  String get add => 'Добавить';

  @override
  String series(int count) {
    return 'Серия: $count';
  }
}
