// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Әдет күнделігі';

  @override
  String get habits => 'Әдеттер';

  @override
  String get add => 'Қосу';

  @override
  String series(int count) {
    return 'Серия: $count';
  }
}
