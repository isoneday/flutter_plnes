import 'package:flutter/material.dart';
 
class ProductSummaryCard extends StatelessWidget {
  final String name;
  final int currentStock;
  final int minimumStock;

  const ProductSummaryCard({
    super.key,
    required this.name,
    required this.currentStock,
    required this.minimumStock,
  });

  String get status {
    if (currentStock <= 0) {
      return 'OUT OF STOCK';
    }

    if (currentStock <= minimumStock) {
      return 'REORDER';
    }

    return 'HEALTHY';
  }

  Color get statusColor {
    switch (status) {
      case 'OUT OF STOCK':
        return Colors.red;
      case 'REORDER':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.inventory_2, size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('Stock: $currentStock / $minimumStock'),
                  const SizedBox(height: 8),
                  Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
