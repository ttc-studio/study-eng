// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_progress_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WordProgressModelAdapter extends TypeAdapter<WordProgressModel> {
  @override
  final int typeId = 0;

  @override
  WordProgressModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WordProgressModel(
      wordId: fields[0] as String,
      isKnown: fields[1] as bool,
      wrongCount: fields[2] as int,
      studyCount: fields[3] as int,
      lastStudied: fields[4] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, WordProgressModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.wordId)
      ..writeByte(1)
      ..write(obj.isKnown)
      ..writeByte(2)
      ..write(obj.wrongCount)
      ..writeByte(3)
      ..write(obj.studyCount)
      ..writeByte(4)
      ..write(obj.lastStudied);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WordProgressModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
