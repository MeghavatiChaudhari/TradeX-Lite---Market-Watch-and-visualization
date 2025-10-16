import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:tradexlite/app/data/models/stock_model.dart';

class WatchlistController extends GetxController {
  late Box<List> _watchlistBox;
  final RxList<Stock> watchlist = <Stock>[].obs;

  @override
  void onInit() async {
    super.onInit();
    await _initHive();
    loadWatchlist();
  }

  Future<void> _initHive() async {
    _watchlistBox = await Hive.openBox<List>('watchlist');
  }

  void loadWatchlist() {
    final List? savedList = _watchlistBox.get('stocks');
    if (savedList != null) {
      watchlist.assignAll(savedList.cast<Stock>());
    }
  }

  void addToWatchlist(Stock stock) {
    if (!watchlist.any((s) => s.id == stock.id)) {
      watchlist.add(stock);
      _saveWatchlist();
      Get.snackbar(
        'Success', 
        '${stock.symbol} added to watchlist',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  void removeFromWatchlist(String stockId) {
    watchlist.removeWhere((stock) => stock.id == stockId);
    _saveWatchlist();
    Get.snackbar(
      'Removed', 
      'Stock removed from watchlist',
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
  }

  bool isInWatchlist(String stockId) {
    return watchlist.any((stock) => stock.id == stockId);
  }

  void _saveWatchlist() {
    _watchlistBox.put('stocks', watchlist.toList());
  }
}