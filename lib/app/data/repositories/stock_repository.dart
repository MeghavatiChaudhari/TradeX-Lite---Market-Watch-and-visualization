import 'dart:math';

import 'package:tradexlite/app/data/models/stock_model.dart';

class StockRepository {
  List<Stock> getMockStocks() {
    final now = DateTime.now();
    return [
      Stock(
        id: '1',
        symbol: 'RELIANCE',
        name: 'Reliance Industries',
        currentPrice: 2456.75,
        previousClose: 2432.50,
        high: 2478.90,
        low: 2420.30,
        open: 2435.00,
        volume: 4523678,
        marketCap: 1567894321000.00,
        intradayData: _generateIntradayData(2456.75, now),
      ),
      Stock(
        id: '2',
        symbol: 'TCS',
        name: 'Tata Consultancy Services',
        currentPrice: 3321.45,
        previousClose: 3298.75,
        high: 3345.60,
        low: 3285.20,
        open: 3302.30,
        volume: 2345678,
        marketCap: 1234567890000.00,
        intradayData: _generateIntradayData(3321.45, now),
      ),
      Stock(
        id: '3',
        symbol: 'INFY',
        name: 'Infosys Limited',
        currentPrice: 1678.90,
        previousClose: 1654.30,
        high: 1690.45,
        low: 1645.60,
        open: 1658.75,
        volume: 3456789,
        marketCap: 698765432100.00,
        intradayData: _generateIntradayData(1678.90, now),
      ),
      Stock(
        id: '4',
        symbol: 'HDFC',
        name: 'HDFC Bank',
        currentPrice: 1543.20,
        previousClose: 1521.80,
        high: 1556.40,
        low: 1512.90,
        open: 1525.60,
        volume: 5678901,
        marketCap: 876543210987.00,
        intradayData: _generateIntradayData(1543.20, now),
      ),
      Stock(
        id: '5',
        symbol: 'ITC',
        name: 'ITC Limited',
        currentPrice: 432.15,
        previousClose: 428.90,
        high: 436.75,
        low: 425.40,
        open: 430.20,
        volume: 6789012,
        marketCap: 543210987654.00,
        intradayData: _generateIntradayData(432.15, now),
      ),
    ];
  }

  List<PricePoint> _generateIntradayData(double currentPrice, DateTime now) {
    final data = <PricePoint>[];
    final random = Random();
    
    for (int i = 0; i < 50; i++) {
      final time = now.subtract(Duration(minutes: (50 - i) * 5));
      final price = currentPrice + (random.nextDouble() - 0.5) * 50;
      data.add(PricePoint(time: time, price: price));
    }
    
    return data;
  }
}