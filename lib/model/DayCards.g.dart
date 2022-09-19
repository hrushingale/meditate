// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'DayCards.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DayCardsAdapter extends TypeAdapter<DayCards> {
  @override
  final int typeId = 0;

  @override
  DayCards read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DayCards()
      ..dateTime = fields[0] as DateTime
      ..title = fields[1] as String
      ..image = fields[2] as String
      ..time = fields[3] as int
      ..notes = fields[4] as String
      ..tapped = fields[5] as bool
      ..timeOfDay = fields[6] as String
      ..hour = fields[7] as int
      ..minutes = fields[8] as int
      ..url = fields[9] as String
      ..startDate = fields[10] as DateTime
      ..endDate = fields[11] as DateTime
      ..type = fields[12] as String
      ..weekly = (fields[13] as List).cast<String>()
      ..fav = fields[14] as bool;
  }

  @override
  void write(BinaryWriter writer, DayCards obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.dateTime)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.image)
      ..writeByte(3)
      ..write(obj.time)
      ..writeByte(4)
      ..write(obj.notes)
      ..writeByte(5)
      ..write(obj.tapped)
      ..writeByte(6)
      ..write(obj.timeOfDay)
      ..writeByte(7)
      ..write(obj.hour)
      ..writeByte(8)
      ..write(obj.minutes)
      ..writeByte(9)
      ..write(obj.url)
      ..writeByte(10)
      ..write(obj.startDate)
      ..writeByte(11)
      ..write(obj.endDate)
      ..writeByte(12)
      ..write(obj.type)
      ..writeByte(13)
      ..write(obj.weekly)
      ..writeByte(14)
      ..write(obj.fav);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayCardsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
