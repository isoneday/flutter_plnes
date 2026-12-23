import 'package:flutter/material.dart';
import 'package:flutter_app_day1/models/product.dart';


class ProductCard extends StatelessWidget {
  final Product product;

  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  Color get statusColor {
    switch (product.stockStatus) {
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
      child: ListTile(
        onTap: onTap,
        leading: const CircleAvatar(child: Icon(Icons.inventory_2)),
        title: Text(product.name),
        subtitle: Text(
          'Stock '
          '${product.currentStock} '
          '/ Min '
          '${product.minimumStock}',
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              product.stockStatus,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            const Icon(Icons.chevron_right, size: 18),
          ],
        ),
      ),
    );
  }
}
