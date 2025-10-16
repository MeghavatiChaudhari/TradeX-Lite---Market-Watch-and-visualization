import 'package:get/get.dart';
import 'package:tradexlite/app/bindings/market_binding.dart';
import 'package:tradexlite/app/ui/pages/detail_page.dart';
import 'package:tradexlite/app/ui/pages/login_page.dart';
import 'package:tradexlite/app/ui/pages/market_page.dart';
import 'package:tradexlite/app/ui/pages/watchlist_page.dart'; 

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: Routes.LOGIN,
      page: () => LoginPage(),
    ),
    GetPage(
      name: Routes.MARKET,
      page: () => MarketPage(),
      binding: MarketBinding(),
    ),
    GetPage(
      name: Routes.DETAIL,
      page: () => DetailPage(),
    ),
    GetPage( 
      name: Routes.WATCHLIST,
      page: () => WatchlistPage(),
    ),
  ];
}