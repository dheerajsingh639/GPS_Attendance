// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_notification_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AdminNotificationModelAdapter
    extends TypeAdapter<AdminNotificationModel> {
  @override
  final int typeId = 0;

  @override
  AdminNotificationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AdminNotificationModel(
      index: fields[0] as String,
      title: fields[1] as String,
      subTitle: fields[2] as String,
      date: fields[3] as String,
      isRead: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, AdminNotificationModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.index)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.subTitle)
      ..writeByte(3)
      ..write(obj.date)
      ..writeByte(4)
      ..write(obj.isRead);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdminNotificationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
