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

  @override
  String get navHome => 'Басты';

  @override
  String get navStats => 'Статистика';

  @override
  String get navSettings => 'Баптаулар';

  @override
  String get navAdd => 'Қосу';

  @override
  String get settingsTitle => 'Баптаулар';

  @override
  String get appearance => 'Сыртқы түр';

  @override
  String get theme => 'Тақырып';

  @override
  String get themeSystem => 'Жүйелік';

  @override
  String get themeLight => 'Жарық';

  @override
  String get themeDark => 'Қараңғы';

  @override
  String get language => 'Тіл';

  @override
  String get habitsSection => 'Әдеттер';

  @override
  String get editHabits => 'Әдеттерді өзгерту';

  @override
  String get editHabitsSubtitle => 'Әдеттерді қосу, өзгерту және жою';

  @override
  String get notifications => 'Хабарламалар';

  @override
  String get timeOfDay => 'Күн уақыты';

  @override
  String get smartAlerts => 'Ақылды ескертулер';

  @override
  String get manageHabitsTitle => 'Әдеттерді басқару';

  @override
  String get addHobbyTitle => 'Әдет қосу';

  @override
  String get sectionHobbies => 'Хоббилер';

  @override
  String get sectionGrateful => 'Алғыс';

  @override
  String get sectionHealthfulness => 'Денсаулық';

  @override
  String get sectionMindfulness => 'Зейін';

  @override
  String get sectionFitness => 'Фитнес';

  @override
  String get search => 'Іздеу';

  @override
  String get all => 'Барлығы';

  @override
  String addedItem(String title) {
    return '\"$title\" қосылды';
  }

  @override
  String get edit => 'Өзгерту';

  @override
  String get delete => 'Жою';

  @override
  String get title => 'Атауы';

  @override
  String get streak => 'Серия';

  @override
  String get progress => 'Прогресс';

  @override
  String get cancel => 'Бас тарту';

  @override
  String get save => 'Сақтау';
}
