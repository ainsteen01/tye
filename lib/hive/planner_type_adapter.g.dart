// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planner_type_adapter.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlannerTypeAdapterAdapter extends TypeAdapter<PlannerTypeAdapter> {
  @override
  final int typeId = 0;

  @override
  PlannerTypeAdapter read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PlannerTypeAdapter(
      dueDate: fields[0] as String,
      purpose: fields[1] as String,
      dueAmount: fields[2] as double,
      dailySaving: fields[3] as double,
      pendingAmount: fields[4] as double,
    );
  }

  @override
  void write(BinaryWriter writer, PlannerTypeAdapter obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.dueDate)
      ..writeByte(1)
      ..write(obj.purpose)
      ..writeByte(2)
      ..write(obj.dueAmount)
      ..writeByte(3)
      ..write(obj.dailySaving)
      ..writeByte(4)
      ..write(obj.pendingAmount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlannerTypeAdapterAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
