// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_db_function_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EmployeeDbFunctionModelAdapter
    extends TypeAdapter<EmployeeDbFunctionModel> {
  @override
  final int typeId = 1;

  @override
  EmployeeDbFunctionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return EmployeeDbFunctionModel(
      latitude: fields[0] as String,
      longitude: fields[1] as String,
      address: fields[2] as String,
      date: fields[3] as String,
      remark2: fields[6] as String,
      remark: fields[4] as String,
      photo: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, EmployeeDbFunctionModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.latitude)
      ..writeByte(1)
      ..write(obj.longitude)
      ..writeByte(2)
      ..write(obj.address)
      ..writeByte(3)
      ..write(obj.date)
      ..writeByte(4)
      ..write(obj.remark)
      ..writeByte(5)
      ..write(obj.photo)
      ..writeByte(6)
      ..write(obj.remark2);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmployeeDbFunctionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
