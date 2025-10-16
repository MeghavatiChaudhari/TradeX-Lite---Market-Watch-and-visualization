import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tradexlite/app/controllers/market_controller.dart';
import 'package:tradexlite/app/controllers/watchlist_controller.dart';
import 'package:tradexlite/app/ui/widgets/settings_model.dart';
import 'package:tradexlite/app/ui/widgets/stock_card.dart';

class MarketPage extends StatelessWidget {
  final MarketController marketController = Get.find();
  final WatchlistController watchlistController = Get.find();

  MarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TradeXlite'),
        actions: [
          // Watchlist button
          Obx(() => Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.star),
                onPressed: () {
                  Get.toNamed('/watchlist');
                },
              ),
              if (watchlistController.watchlist.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      watchlistController.watchlist.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          )),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: StockSearchDelegate(marketController),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              showSettingsModal(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Obx(() => Text(
              'Market Watch - ${marketController.currency.value}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )),
          ),
          Expanded(
            child: Obx(() {
              if (marketController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              
              return ListView.builder(
                itemCount: marketController.filteredStocks.length,
                itemBuilder: (context, index) {
                  final stock = marketController.filteredStocks[index];
                  return StockCard(
                    stock: stock,
                    onTap: () {
                      Get.toNamed('/detail', arguments: stock.id);
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showSettingsModal(context);
        },
        child: const Icon(Icons.settings),
      ),
    );
  }
}



  

class StockSearchDelegate extends SearchDelegate {
  final MarketController marketController;
  
  StockSearchDelegate(this.marketController);

  @override
  String get searchFieldLabel => 'Search stocks...';

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
          },
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults();
  }

  Widget _buildSearchResults() {
    // Perform search filtering locally
    final searchResults = query.isEmpty
        ? marketController.stocks
        : marketController.stocks.where((stock) {
            return stock.symbol.toLowerCase().contains(query.toLowerCase()) ||
                stock.name.toLowerCase().contains(query.toLowerCase());
          }).toList();

    if (searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'No stocks found for "$query"',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: searchResults.length,
      itemBuilder: (context, index) {
        final stock = searchResults[index];
        return StockCard(
          stock: stock,
          onTap: () {
            close(context, null);
            Get.toNamed('/detail', arguments: stock.id);
          },
        );
      },
    );
  }
}