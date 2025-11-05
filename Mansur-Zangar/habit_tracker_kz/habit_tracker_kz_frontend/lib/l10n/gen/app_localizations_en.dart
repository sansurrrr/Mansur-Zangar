// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Habit Tracker';

  @override
  String get habits => 'Habits';

  @override
  String get add => 'Add';

  @override
  String series(int count) {
    return 'Streak: $count';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navStats => 'Stats';

  @override
  String get navSettings => 'Settings';

  @override
  String get navAdd => 'Add';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get habitsSection => 'Habits';

  @override
  String get editHabits => 'Edit Habits';

  @override
  String get editHabitsSubtitle => 'Add, edit or delete habits';

  @override
  String get notifications => 'Notifications';

  @override
  String get timeOfDay => 'Time of Day';

  @override
  String get smartAlerts => 'Smart Alerts';

  @override
  String get manageHabitsTitle => 'Manage Habits';

  @override
  String get addHobbyTitle => 'Add Habit';

  @override
  String get sectionHobbies => 'Hobbies';

  @override
  String get sectionGrateful => 'Grateful';

  @override
  String get sectionHealthfulness => 'Healthfulness';

  @override
  String get sectionMindfulness => 'Mindfulness';

  @override
  String get sectionFitness => 'Fitness';

  @override
  String get search => 'Search';

  @override
  String get all => 'All';

  @override
  String addedItem(String title) {
    return '\"$title\" added';
  }

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get title => 'Title';

  @override
  String get streak => 'Streak';

  @override
  String get progress => 'Progress';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';
}
