import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:habit_tracker_kz/features/habits/domain/habit.dart';

class HabitsRepository {
  final Box<Habit> _box;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  HabitsRepository(this._box);

  // Получить ID текущего пользователя
  String? get _userId => _auth.currentUser?.uid;

  // Получить все привычки (сначала из Firestore, потом из Hive)
  Future<List<Habit>> fetchAll() async {
    if (_userId != null) {
      try {
        final snapshot = await _firestore
            .collection('users')
            .doc(_userId)
            .collection('habits')
            .get();

        final habits = snapshot.docs.map((doc) {
          final data = doc.data();
          return _habitFromFirestore(doc.id, data);
        }).toList();

        // Синхронизируем с локальным хранилищем
        for (var habit in habits) {
          await _box.put(habit.id, habit);
        }

        return habits;
      } catch (e) {
        print('Ошибка загрузки из Firestore: $e');
        // Возвращаем локальные данные при ошибке
        return _box.values.toList(growable: false);
      }
    }
    
    // Если пользователь не авторизован, возвращаем локальные данные
    return _box.values.toList(growable: false);
  }

  // Добавить привычку
  Future<void> add(Habit habit) async {
    // Сохраняем локально
    await _box.put(habit.id, habit);

    // Сохраняем в Firestore, если пользователь авторизован
    if (_userId != null) {
      try {
        await _firestore
            .collection('users')
            .doc(_userId)
            .collection('habits')
            .doc(habit.id)
            .set(_habitToFirestore(habit));
      } catch (e) {
        print('Ошибка сохранения в Firestore: $e');
      }
    }
  }

  // Обновить привычку
  Future<void> update(Habit habit) async {
    // Обновляем локально
    await _box.put(habit.id, habit);

    // Обновляем в Firestore, если пользователь авторизован
    if (_userId != null) {
      try {
        await _firestore
            .collection('users')
            .doc(_userId)
            .collection('habits')
            .doc(habit.id)
            .update(_habitToFirestore(habit));
      } catch (e) {
        print('Ошибка обновления в Firestore: $e');
      }
    }
  }

  // Удалить привычку
  Future<void> remove(String id) async {
    // Удаляем локально
    await _box.delete(id);

    // Удаляем из Firestore, если пользователь авторизован
    if (_userId != null) {
      try {
        await _firestore
            .collection('users')
            .doc(_userId)
            .collection('habits')
            .doc(id)
            .delete();
      } catch (e) {
        print('Ошибка удаления из Firestore: $e');
      }
    }
  }

  // Преобразование Habit в Map для Firestore
  Map<String, dynamic> _habitToFirestore(Habit habit) {
    return {
      'title': habit.title,
      'streak': habit.streak,
      'progress': habit.progress,
      'goalValue': habit.goalValue,
      'goalUnit': habit.goalUnit,
      'frequency': habit.frequency?.index,
      'daysOfWeek': habit.daysOfWeek,
      'times': habit.times,
      'iconCodePoint': habit.iconCodePoint,
      'colorValue': habit.colorValue,
      'sound': habit.sound,
      'notes': habit.notes,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  // Преобразование Map из Firestore в Habit
  Habit _habitFromFirestore(String id, Map<String, dynamic> data) {
    return Habit(
      id: id,
      title: data['title'] as String? ?? '',
      streak: data['streak'] as int? ?? 0,
      progress: (data['progress'] as num?)?.toDouble() ?? 0.0,
      goalValue: (data['goalValue'] as num?)?.toDouble(),
      goalUnit: data['goalUnit'] as String?,
      frequency: data['frequency'] != null
          ? HabitFrequency.values[data['frequency'] as int]
          : null,
      daysOfWeek: (data['daysOfWeek'] as List?)?.cast<int>(),
      times: (data['times'] as List?)?.cast<String>(),
      iconCodePoint: data['iconCodePoint'] as int?,
      colorValue: data['colorValue'] as int?,
      sound: data['sound'] as String?,
      notes: data['notes'] as String?,
    );
  }
}
