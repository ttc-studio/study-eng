// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'study_session_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StudySessionModelAdapter extends TypeAdapter<StudySessionModel> {
  @override
  final int typeId = 1;

  @override
  StudySessionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StudySessionModel(
      id: fields[0] as String,
      date: fields[1] as DateTime,
      wordsStudied: fields[2] as int,
      knownCount: fields[3] as int,
      unknownCount: fields[4] as int,
      durationSeconds: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, StudySessionModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.wordsStudied)
      ..writeByte(3)
      ..write(obj.knownCount)
      ..writeByte(4)
      ..write(obj.unknownCount)
      ..writeByte(5)
      ..write(obj.durationSeconds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StudySessionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
