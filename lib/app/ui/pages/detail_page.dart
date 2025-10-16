import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:tradexlite/app/controllers/market_controller.dart';
import 'package:tradexlite/app/controllers/watchlist_controller.dart';
import 'package:tradexlite/app/data/models/stock_model.dart';

class DetailPage extends StatelessWidget {
  final MarketController marketController = Get.find();
  final WatchlistController watchlistController = Get.find();

  DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String stockId = Get.arguments;
    final Stock? stock = marketController.getStockById(stockId);

    if (stock == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Stock Not Found'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
        ),
        body: const Center(child: Text('Stock not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${stock.symbol} - ${stock.name}'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          Obx(() => IconButton(
            icon: Icon(
              watchlistController.isInWatchlist(stock.id)
                  ? Icons.star
                  : Icons.star_border,
              color: watchlistController.isInWatchlist(stock.id)
                  ? Colors.amber
                  : null,
            ),
            onPressed: () {
              if (watchlistController.isInWatchlist(stock.id)) {
                watchlistController.removeFromWatchlist(stock.id);
              } else {
                watchlistController.addToWatchlist(stock);
              }
            },
          )),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Row(
              children: [
                Expanded(
                  child: Text(
                    '₹${stock.currentPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: stock.change >= 0 ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    stock.changePercentDisplay,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              stock.changeDisplay,
              style: TextStyle(
                color: stock.change >= 0 ? Colors.green : Colors.red,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 24),

            
            Container(
              height: 200,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: stock.intradayData.asMap().entries.map((e) {
                        return FlSpot(
                          e.key.toDouble(),
                          e.value.price,
                        );
                      }).toList(),
                      isCurved: true,
                      color: stock.change >= 0 ? Colors.green : Colors.red,
                      barWidth: 2,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            
            const Text(
              'Key Metrics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            
            _buildMetricsGrid(stock, context),
            
            const SizedBox(height: 20), 
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsGrid(Stock stock, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = (screenWidth - 48) / 2; 
    
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        SizedBox(
          width: itemWidth,
          child: _buildMetricItem('High', '₹${stock.high.toStringAsFixed(2)}'),
        ),
        SizedBox(
          width: itemWidth,
          child: _buildMetricItem('Low', '₹${stock.low.toStringAsFixed(2)}'),
        ),
        SizedBox(
          width: itemWidth,
          child: _buildMetricItem('Open', '₹${stock.open.toStringAsFixed(2)}'),
        ),
        SizedBox(
          width: itemWidth,
          child: _buildMetricItem('Previous Close', '₹${stock.previousClose.toStringAsFixed(2)}'),
        ),
        SizedBox(
          width: itemWidth,
          child: _buildMetricItem('Volume', _formatNumber(stock.volume)),
        ),
        SizedBox(
          width: itemWidth,
          child: _buildMetricItem('Market Cap', _formatMarketCap(stock.marketCap)),
        ),
      ],
    );
  }

  Widget _buildMetricItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10), 
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[50],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, 
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11, 
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2), 
          Text(
            value,
            style: const TextStyle(
              fontSize: 12, 
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItemCompact(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[50],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 10000000) {
      return '${(number / 10000000).toStringAsFixed(2)}Cr';
    } else if (number >= 100000) {
      return '${(number / 100000).toStringAsFixed(2)}L';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(2)}K';
    }
    return number.toString();
  }

  String _formatMarketCap(double marketCap) {
    if (marketCap >= 1000000000000) {
      return '₹${(marketCap / 1000000000000).toStringAsFixed(2)}T';
    } else if (marketCap >= 10000000) {
      return '₹${(marketCap / 10000000).toStringAsFixed(2)}Cr';
    } else if (marketCap >= 100000) {
      return '₹${(marketCap / 100000).toStringAsFixed(2)}L';
    }
    return '₹${marketCap.toStringAsFixed(2)}';
  }
}