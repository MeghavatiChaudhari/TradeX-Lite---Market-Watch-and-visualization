import 'package:get/get.dart';
import 'package:tradexlite/app/data/models/stock_model.dart';
import 'package:tradexlite/app/data/repositories/stock_repository.dart';

class MarketController extends GetxController {
  final StockRepository _stockRepository = StockRepository();
  final RxList<Stock> stocks = <Stock>[].obs;
  final RxList<Stock> filteredStocks = <Stock>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString currency = 'INR'.obs;
  final RxInt refreshInterval = 5.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadStocks();
    startPriceUpdates();
  }

  void loadStocks() {
    isLoading.value = true;
    stocks.value = _stockRepository.getMockStocks();
    filteredStocks.value = List.from(stocks); 
    isLoading.value = false;
  }

  void startPriceUpdates() {
    Future.delayed(Duration(seconds: refreshInterval.value), () {
      if (stocks.isNotEmpty) {
        for (var stock in stocks) {
          stock.updatePrice();
        }
        if (searchQuery.value.isEmpty) {
          filteredStocks.value = List.from(stocks);
        } else {
          _performFiltering(searchQuery.value);
        }
      }
      startPriceUpdates();
    });
  }

  void _performFiltering(String query) {
    final filtered = stocks.where((stock) {
      return stock.symbol.toLowerCase().contains(query.toLowerCase()) ||
          stock.name.toLowerCase().contains(query.toLowerCase());
    }).toList();
    filteredStocks.value = filtered;
  }

  void setSearchQuery(String query) {
    Future.microtask(() {
      searchQuery.value = query;
      _performFiltering(query);
    });
  }

  void toggleCurrency() {
    currency.value = currency.value == 'INR' ? 'USD' : 'INR';
  }

  void setRefreshInterval(int interval) {
    refreshInterval.value = interval;
  }

  Stock? getStockById(String id) {
    try {
      return stocks.firstWhere((stock) => stock.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Stock> getFilteredStocksForSearch(String query) {
    if (query.isEmpty) {
      return List.from(stocks);
    }
    return stocks.where((stock) {
      return stock.symbol.toLowerCase().contains(query.toLowerCase()) ||
          stock.name.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}