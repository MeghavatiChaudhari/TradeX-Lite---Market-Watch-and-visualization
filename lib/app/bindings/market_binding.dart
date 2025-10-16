import 'package:get/get.dart';
import 'package:tradexlite/app/controllers/auth_controller.dart';
import 'package:tradexlite/app/controllers/market_controller.dart';
import 'package:tradexlite/app/controllers/watchlist_controller.dart';

class MarketBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketController>(() => MarketController());
    Get.lazyPut<WatchlistController>(() => WatchlistController());
    Get.lazyPut<AuthController>(() => AuthController());
  }
}