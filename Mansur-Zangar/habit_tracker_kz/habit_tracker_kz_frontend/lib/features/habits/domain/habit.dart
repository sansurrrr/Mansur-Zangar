import 'package:hive/hive.dart';

class Habit {
  final String id;
  final String title;
  final int streak;
  final double progress; // 0..1
  final double? goalValue;
  final String? goalUnit;
  final HabitFrequency? frequency;
  final List<int>? daysOfWeek; // 1=Mon..7=Sun
  final List<String>? times; // HH:mm
  final int? iconCodePoint;
  final int? colorValue;
  final String? sound;
  final String? notes;

  const Habit({
    required this.id,
    required this.title,
    required this.streak,
    required this.progress,
    this.goalValue,
    this.goalUnit,
    this.frequency,
    this.daysOfWeek,
    this.times,
    this.iconCodePoint,
    this.colorValue,
    this.sound,
    this.notes,
  });

  Habit copyWith({
    String? id,
    String? title,
    int? streak,
    double? progress,
    double? goalValue,
    String? goalUnit,
    HabitFrequency? frequency,
    List<int>? daysOfWeek,
    List<String>? times,
    int? iconCodePoint,
    int? colorValue,
    String? sound,
    String? notes,
  }) {
    return Habit(
      id: id ?? this.id,
      title: title ?? this.title,
      streak: streak ?? this.streak,
      progress: progress ?? this.progress,
      goalValue: goalValue ?? this.goalValue,
      goalUnit: goalUnit ?? this.goalUnit,
      frequency: frequency ?? this.frequency,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      times: times ?? this.times,
      iconCodePoint: iconCodePoint ?? this.iconCodePoint,
      colorValue: colorValue ?? this.colorValue,
      sound: sound ?? this.sound,
      notes: notes ?? this.notes,
    );
  }
}

enum HabitFrequency { daily, weekly, monthly }

class HabitAdapter extends TypeAdapter<Habit> {
  @override
  final int typeId = 1;

  @override
  Habit read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numOfFields; i++) {
      fields[reader.readByte()] = reader.read();
    }
    return Habit(
      id: fields[0] as String,
      title: fields[1] as String,
      streak: fields[2] as int,
      progress: (fields[3] as num).toDouble(),
      goalValue: fields[4] as double?,
      goalUnit: fields[5] as String?,
      frequency: (fields[6] is int)
          ? HabitFrequency.values[(fields[6] as int)]
          : fields[6] as HabitFrequency?,
      daysOfWeek: (fields[7] as List?)?.cast<int>(),
      times: (fields[8] as List?)?.cast<String>(),
      iconCodePoint: fields[9] as int?,
      colorValue: fields[10] as int?,
      sound: fields[11] as String?,
      notes: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Habit obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.streak)
      ..writeByte(3)
      ..write(obj.progress)
      ..writeByte(4)
      ..write(obj.goalValue)
      ..writeByte(5)
      ..write(obj.goalUnit)
      ..writeByte(6)
      ..write(obj.frequency?.index)
      ..writeByte(7)
      ..write(obj.daysOfWeek)
      ..writeByte(8)
      ..write(obj.times)
      ..writeByte(9)
      ..write(obj.iconCodePoint)
      ..writeByte(10)
      ..write(obj.colorValue)
      ..writeByte(11)
      ..write(obj.sound)
      ..writeByte(12)
      ..write(obj.notes);
  }
}
