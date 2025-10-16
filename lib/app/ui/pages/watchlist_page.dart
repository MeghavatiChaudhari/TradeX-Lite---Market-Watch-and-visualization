import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tradexlite/app/controllers/watchlist_controller.dart';
import 'package:tradexlite/app/ui/widgets/stock_card.dart';

class WatchlistPage extends StatelessWidget {
  final WatchlistController watchlistController = Get.find();

  WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Watchlist'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (watchlistController.watchlist.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.star_border,
                  size: 64,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  'Your watchlist is empty',
                  style: TextStyle(
                    fontSize: 18,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap the star icon on any stock to add it here',
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            // Header with count
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                border: Border(
                  bottom: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                ),
              ),
              child: Text(
                '${watchlistController.watchlist.length} stocks in watchlist',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            
            // Watchlist stocks
            Expanded(
              child: ListView.builder(
                itemCount: watchlistController.watchlist.length,
                itemBuilder: (context, index) {
                  final stock = watchlistController.watchlist[index];
                  return StockCard(
                    stock: stock,
                    onTap: () {
                      Get.toNamed('/detail', arguments: stock.id);
                    },
                    showRemoveButton: true,
                    onRemove: () {
                      watchlistController.removeFromWatchlist(stock.id);
                    },
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}