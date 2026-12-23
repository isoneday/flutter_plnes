import 'package:flutter/material.dart';
import 'package:flutter_app_day1/models/product.dart';


class ProductDetailScreen
    extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          'Product Detail',
        ),
      ),
      body: ListView(
        padding:
            const EdgeInsets.all(
          16,
        ),
        children: [
          Text(
            product.name,
            style:
                Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(
                      fontWeight:
                          FontWeight.bold,
                    ),
          ),
          const SizedBox(
            height: 16,
          ),
          Text(
            'Current Stock: '
            '${product.currentStock}',
          ),
          Text(
            'Minimum Stock: '
            '${product.minimumStock}',
          ),
          Text(
            'Status: '
            '${product.stockStatus}',
          ),
          Text(
            'Reorder Gap: '
            '${product.reorderGap}',
          ),
        ],
      ),
    );
  }
}
