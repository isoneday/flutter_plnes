import 'package:flutter/material.dart';
import 'package:flutter_app_day1/models/product.dart';

import '../data/product_database.dart'; 
import 'product_form_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Product product;
  bool loading = false;
  bool changed = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    product = widget.product;
  }

  Future<void> reloadProduct() async {
    final id = product.id;
    if (id == null) return;
    setState(() {
      loading = true;
      errorMessage = null;
    });
    try {
      final refreshed = await ProductDatabase.instance.getProduct(id);
      if (!mounted) return;
      if (refreshed == null) {
        Navigator.of(context).pop(true);
        return;
      }
      setState(() {
        product = refreshed;
        loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        loading = false;
        errorMessage = 'Reload failed: $error';
      });
    }
  }

  Future<void> editProduct({bool asDialog = false}) async {
    final result = await (asDialog
        ? showDialog<bool>(
            context: context,
            barrierDismissible: false,
            builder: (_) => ProductFormScreen.dialog(product: product),
          )
        : Navigator.of(context).push<bool>(
            MaterialPageRoute<bool>(
              builder: (_) => ProductFormScreen(product: product),
            ),
          ));
    if (result == true && mounted) {
      changed = true;
      await reloadProduct();
    }
  }

  Future<void> deleteProduct() async {
    final id = product.id;
    if (id == null || loading) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Product?'),
        content: Text('Delete ${product.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => loading = true);
    try {
      final count = await ProductDatabase.instance.deleteProduct(id);
      if (count != 1) throw StateError('Product no longer exists');
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Delete failed: $error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = product.id != null && !loading && errorMessage == null;
    final colors = Theme.of(context).colorScheme;
    return PopScope<bool>(
      canPop: !loading && !changed,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !loading && changed) Navigator.of(context).pop(true);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Product Detail'),
          actions: [
            IconButton(
              tooltip: 'Edit',
              onPressed: canEdit ? editProduct : null,
              icon: const Icon(Icons.edit),
            ),
            IconButton(
              tooltip: 'Delete',
              onPressed: canEdit ? deleteProduct : null,
              icon: const Icon(Icons.delete),
            ),
          ],
        ),
        body: SafeArea(child: buildBody()),
        floatingActionButton: product.id == null
            ? null
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  FloatingActionButton.extended(
                    heroTag: 'product-detail-edit-popup',
                    tooltip: 'Edit in popup',
                    onPressed: canEdit
                        ? () => editProduct(asDialog: true)
                        : null,
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ),
                  const SizedBox(height: 12),
                  FloatingActionButton.extended(
                    heroTag: 'product-detail-delete-popup',
                    tooltip: 'Delete in popup',
                    backgroundColor: colors.errorContainer,
                    foregroundColor: colors.onErrorContainer,
                    onPressed: canEdit ? deleteProduct : null,
                    icon: const Icon(Icons.delete),
                    label: const Text('Delete'),
                  ),
                ],
              ),
      ),
    );
  }

  Widget buildBody() {
    if (loading) return const Center(child: CircularProgressIndicator());
    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(errorMessage!, textAlign: TextAlign.center),
              FilledButton(
                onPressed: reloadProduct,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    return ListView(
      padding: EdgeInsets.fromLTRB(16, 16, 16, product.id == null ? 16 : 160),
      children: [
        Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (product.id != null) Text('Product ID: ${product.id}'),
                const SizedBox(height: 8),
                Text('Current Stock: ${product.currentStock}'),
                const SizedBox(height: 8),
                Text('Minimum Stock: ${product.minimumStock}'),
                const SizedBox(height: 8),
                Text('Status: ${product.stockStatus}'),
                const SizedBox(height: 8),
                Text('Reorder Gap: ${product.reorderGap}'),
              ],
            ),
          ),
        ),
        if (product.id == null) ...[
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Close with Change'),
          ),
        ],
      ],
    );
  }
}
