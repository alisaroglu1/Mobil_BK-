part of 'olcum_model.dart';

class OlcumModelAdapter extends TypeAdapter<OlcumModel> {
  @override
  final int typeId = 0;

  @override
  OlcumModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OlcumModel(
      boy: fields[0] as double,
      kilo: fields[1] as double,
      tarih: fields[2] as DateTime,
      bki: fields[3] as double,
      kategori: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, OlcumModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.boy)
      ..writeByte(1)
      ..write(obj.kilo)
      ..writeByte(2)
      ..write(obj.tarih)
      ..writeByte(3)
      ..write(obj.bki)
      ..writeByte(4)
      ..write(obj.kategori);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OlcumModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}