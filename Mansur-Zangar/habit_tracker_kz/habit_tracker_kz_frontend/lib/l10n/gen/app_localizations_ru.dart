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

  @override
  String get navHome => 'Главная';

  @override
  String get navStats => 'Статистика';

  @override
  String get navSettings => 'Настройки';

  @override
  String get navAdd => 'Добавить';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get language => 'Язык';

  @override
  String get habitsSection => 'Привычки';

  @override
  String get editHabits => 'Редактировать привычки';

  @override
  String get editHabitsSubtitle => 'Добавлять, изменять и удалять привычки';

  @override
  String get notifications => 'Уведомления';

  @override
  String get timeOfDay => 'Время дня';

  @override
  String get smartAlerts => 'Умные напоминания';

  @override
  String get manageHabitsTitle => 'Управление привычками';

  @override
  String get addHobbyTitle => 'Добавить привычку';

  @override
  String get sectionHobbies => 'Хобби';

  @override
  String get sectionGrateful => 'Благодарность';

  @override
  String get sectionHealthfulness => 'Здоровье';

  @override
  String get sectionMindfulness => 'Осознанность';

  @override
  String get sectionFitness => 'Фитнес';

  @override
  String get search => 'Поиск';

  @override
  String get all => 'Все';

  @override
  String addedItem(String title) {
    return '\"$title\" добавлено';
  }

  @override
  String get edit => 'Изменить';

  @override
  String get delete => 'Удалить';

  @override
  String get title => 'Название';

  @override
  String get streak => 'Серия';

  @override
  String get progress => 'Прогресс';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';
}
