// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StockAdapter extends TypeAdapter<Stock> {
  @override
  final int typeId = 0;

  @override
  Stock read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Stock(
      id: fields[0] as String,
      symbol: fields[1] as String,
      name: fields[2] as String,
      currentPrice: fields[3] as double,
      previousClose: fields[4] as double,
      high: fields[7] as double,
      low: fields[8] as double,
      open: fields[9] as double,
      volume: fields[10] as int,
      marketCap: fields[11] as double,
      intradayData: (fields[12] as List).cast<PricePoint>(),
    )
      ..change = fields[5] as double
      ..changePercent = fields[6] as double;
  }

  @override
  void write(BinaryWriter writer, Stock obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.symbol)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.currentPrice)
      ..writeByte(4)
      ..write(obj.previousClose)
      ..writeByte(5)
      ..write(obj.change)
      ..writeByte(6)
      ..write(obj.changePercent)
      ..writeByte(7)
      ..write(obj.high)
      ..writeByte(8)
      ..write(obj.low)
      ..writeByte(9)
      ..write(obj.open)
      ..writeByte(10)
      ..write(obj.volume)
      ..writeByte(11)
      ..write(obj.marketCap)
      ..writeByte(12)
      ..write(obj.intradayData);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PricePointAdapter extends TypeAdapter<PricePoint> {
  @override
  final int typeId = 1;

  @override
  PricePoint read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PricePoint(
      time: fields[0] as DateTime,
      price: fields[1] as double,
    );
  }

  @override
  void write(BinaryWriter writer, PricePoint obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.time)
      ..writeByte(1)
      ..write(obj.price);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PricePointAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
