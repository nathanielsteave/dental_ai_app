// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_scan.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HealthScanAdapter extends TypeAdapter<HealthScan> {
  @override
  final int typeId = 0;

  @override
  HealthScan read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HealthScan(
      id: fields[0] as String,
      scanDate: fields[1] as DateTime,
      cariesScore: fields[2] as double,
      plaqueScore: fields[3] as double,
      gumScore: fields[4] as double,
      overallScore: fields[5] as double,
      riskLevel: fields[6] as String,
      recommendations: (fields[7] as Map).cast<String, double>(),
      imagePath: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, HealthScan obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.scanDate)
      ..writeByte(2)
      ..write(obj.cariesScore)
      ..writeByte(3)
      ..write(obj.plaqueScore)
      ..writeByte(4)
      ..write(obj.gumScore)
      ..writeByte(5)
      ..write(obj.overallScore)
      ..writeByte(6)
      ..write(obj.riskLevel)
      ..writeByte(7)
      ..write(obj.recommendations)
      ..writeByte(8)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthScanAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
