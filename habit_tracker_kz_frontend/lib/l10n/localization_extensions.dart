import 'gen/app_localizations.dart';

extension AppLocalizationsItemsExt on AppLocalizations {
  // Predefined habit items
  String get itemReading => localeName.startsWith('ru')
      ? 'Чтение'
      : localeName.startsWith('kk')
          ? 'Оқу'
          : 'Reading';
  String get itemDrawing => localeName.startsWith('ru')
      ? 'Рисование'
      : localeName.startsWith('kk')
          ? 'Сурет салу'
          : 'Drawing';
  String get itemPainting => localeName.startsWith('ru')
      ? 'Живопись'
      : localeName.startsWith('kk')
          ? 'Кескіндеме'
          : 'Painting';
  String get itemWriting => localeName.startsWith('ru')
      ? 'Письмо'
      : localeName.startsWith('kk')
          ? 'Жазу'
          : 'Writing';
  String get itemPhotography => localeName.startsWith('ru')
      ? 'Фотография'
      : localeName.startsWith('kk')
          ? 'Фотосурет'
          : 'Photography';
  String get itemMusicPractice => localeName.startsWith('ru')
      ? 'Музыкальная практика'
      : localeName.startsWith('kk')
          ? 'Музыка жаттығуы'
          : 'Music Practice';
  String get itemGratefulJournal => localeName.startsWith('ru')
      ? 'Дневник благодарности'
      : localeName.startsWith('kk')
          ? 'Алғыс күнделігі'
          : 'Grateful Journal';
  String get itemThreeGoodThings => localeName.startsWith('ru')
      ? '3 хорошие вещи'
      : localeName.startsWith('kk')
          ? '3 жақсы нәрсе'
          : '3 Good Things';
  String get itemComplimentSomeone => localeName.startsWith('ru')
      ? 'Сделать комплимент'
      : localeName.startsWith('kk')
          ? 'Комплимент айту'
          : 'Compliment Someone';
  String get itemSleepBy2300 => localeName.startsWith('ru')
      ? 'Спать до 23:00'
      : localeName.startsWith('kk')
          ? '23:00 дейін ұйықтау'
          : 'Sleep by 23:00';
  String get itemDrinkWater => localeName.startsWith('ru')
      ? 'Пить воду'
      : localeName.startsWith('kk')
          ? 'Су ішу'
          : 'Drink Water';
  String get itemHealthyMeal => localeName.startsWith('ru')
      ? 'Здоровое питание'
      : localeName.startsWith('kk')
          ? 'Дұрыс тамақ'
          : 'Healthy Meal';
  String get itemMeditation => localeName.startsWith('ru')
      ? 'Медитация'
      : localeName.startsWith('kk')
          ? 'Медитация'
          : 'Meditation';
  String get itemBreathing => localeName.startsWith('ru')
      ? 'Дыхательные упражнения'
      : localeName.startsWith('kk')
          ? 'Дем алу жаттығулары'
          : 'Breathing';
  String get itemDigitalDetox => localeName.startsWith('ru')
      ? 'Цифровой детокс'
      : localeName.startsWith('kk')
          ? 'Цифрлық детокс'
          : 'Digital Detox';
  String get itemRunning => localeName.startsWith('ru')
      ? 'Бег'
      : localeName.startsWith('kk')
          ? 'Жүгіру'
          : 'Running';
  String get itemGymWorkout => localeName.startsWith('ru')
      ? 'Тренировка в зале'
      : localeName.startsWith('kk')
          ? 'Залда жаттығу'
          : 'Gym Workout';
  String get itemYoga => localeName.startsWith('ru')
      ? 'Йога'
      : localeName.startsWith('kk')
          ? 'Йога'
          : 'Yoga';
  String get itemStretching => localeName.startsWith('ru')
      ? 'Растяжка'
      : localeName.startsWith('kk')
          ? 'Созылу'
          : 'Stretching';
  String get itemWalk10kSteps => localeName.startsWith('ru')
      ? '10k шагов'
      : localeName.startsWith('kk')
          ? '10k қадам'
          : 'Walk 10k steps';

  // Stats and router
  String get overview => localeName.startsWith('ru')
      ? 'Обзор'
      : localeName.startsWith('kk')
          ? 'Шолу'
          : 'Overview';
  String get comingSoon => localeName.startsWith('ru')
      ? 'Скоро: графики серий, процент выполнения'
      : localeName.startsWith('kk')
          ? 'Жақында: серия графиктері, аяқталу пайызы'
          : 'Coming soon: streak charts, completion rates';
  String get routeNotFound => localeName.startsWith('ru')
      ? 'Маршрут не найден'
      : localeName.startsWith('kk')
          ? 'Маршрут табылмады'
          : 'Route not found';

  // Language labels
  String get languageSystemLabel => localeName.startsWith('ru')
      ? 'Системный'
      : localeName.startsWith('kk')
          ? 'Жүйелік'
          : 'System';
  String get languageEnglishLabel => 'English';
  String get languageKazakhLabel => 'Қазақ';
  String get languageRussianLabel => 'Русский';
}
