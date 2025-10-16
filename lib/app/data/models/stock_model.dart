import 'dart:math';

import 'package:hive/hive.dart';

part 'stock_model.g.dart';

@HiveType(typeId: 0)
class Stock extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String symbol;
  
  @HiveField(2)
  final String name;
  
  @HiveField(3)
  double currentPrice;
  
  @HiveField(4)
  double previousClose;
  
  @HiveField(5)
  late double change;
  
  @HiveField(6)
  late double changePercent;
  
  @HiveField(7)
  double high;
  
  @HiveField(8)
  double low;
  
  @HiveField(9)
  double open;
  
  @HiveField(10)
  int volume;
  
  @HiveField(11)
  double marketCap;
  
  @HiveField(12)
  List<PricePoint> intradayData;

  Stock({
    required this.id,
    required this.symbol,
    required this.name,
    required this.currentPrice,
    required this.previousClose,
    required this.high,
    required this.low,
    required this.open,
    required this.volume,
    required this.marketCap,
    required this.intradayData,
  }) {
    // Initialize change and changePercent in the constructor body
    change = currentPrice - previousClose;
    changePercent = (change / previousClose) * 100;
  }

  void updatePrice() {
    final random = Random();
    final changeFactor = (random.nextDouble() - 0.5) * 10;
    currentPrice = (currentPrice + changeFactor).clamp(low, high);
    
    change = currentPrice - previousClose;
    changePercent = (change / previousClose) * 100;

    // Update intraday data
    final now = DateTime.now();
    intradayData.add(PricePoint(
      time: now,
      price: currentPrice,
    ));
    
    // Keep only last 24 hours data
    if (intradayData.length > 100) {
      intradayData.removeAt(0);
    }
  }

  String get changeDisplay => change >= 0 ? '+${change.toStringAsFixed(2)}' : change.toStringAsFixed(2);
  String get changePercentDisplay => change >= 0 ? '+${changePercent.toStringAsFixed(2)}%' : '${changePercent.toStringAsFixed(2)}%';
}

@HiveType(typeId: 1)
class PricePoint {
  @HiveField(0)
  final DateTime time;
  
  @HiveField(1)
  final double price;

  PricePoint({
    required this.time,
    required this.price,
  });
}