import 'package:flutter/material.dart';
import 'package:flutter_app_day1/models/product.dart';

import '../data/product_database.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;
  final bool asDialog;

  const ProductFormScreen({super.key, this.product}) : asDialog = false;

  const ProductFormScreen.dialog({super.key, required Product this.product})
    : asDialog = true;

  bool get isEditing => product != null;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final currentStockController = TextEditingController();
  final minimumStockController = TextEditingController();
  bool saving = false;
  String? saveError;

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    if (product != null) {
      nameController.text = product.name;
      currentStockController.text = product.currentStock.toString();
      minimumStockController.text = product.minimumStock.toString();
    }
  }

  String? validateRequired(String? value, String label) {
    if (value == null || value.trim().isEmpty) return '$label is required';
    return null;
  }

  String? validateStock(String? value, String label, int minimum) {
    final number = int.tryParse(value?.trim() ?? '', radix: 10);
    if (number == null) return '$label must be an integer';
    if (number < minimum) return '$label must be >= $minimum';
    return null;
  }

  Future<void> save() async {
    if (saving || !(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      saving = true;
      saveError = null;
    });

    try {
      final name = nameController.text.trim();
      final currentStock = int.parse(currentStockController.text.trim());
      final minimumStock = int.parse(minimumStockController.text.trim());
      final existing = widget.product;
      final db = ProductDatabase.instance;

      if (existing == null) {
        await db.insertProduct(
          Product(
            name: name,
            currentStock: currentStock,
            minimumStock: minimumStock,
          ),
        );
      } else {
        final count = await db.updateProduct(
          existing.copyWith(
            name: name,
            currentStock: currentStock,
            minimumStock: minimumStock,
          ),
        );
        if (count != 1) throw StateError("Product no longer exists");
      }
      if(!mounted) return;
      Navigator.of(context).pop(true);
    } catch (error) {
      final message = "save failed: $error";
      setState(() {
        saving = false;
        saveError = widget.asDialog ? message : null;
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    currentStockController.dispose();
    minimumStockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.isEditing ? 'Edit Product' : 'Add Product';
    final form = Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            enabled: !saving,
            controller: nameController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'Product Name'),
            validator: (value) => validateRequired(value, 'Product name'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            enabled: !saving,
            controller: currentStockController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'Current Stock'),
            validator: (value) => validateStock(value, 'Current stock', 0),
          ),
          const SizedBox(height: 16),
          TextFormField(
            enabled: !saving,
            controller: minimumStockController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Minimum Stock'),
            validator: (value) => validateStock(value, 'Minimum stock', 1),
          ),
          if (saveError != null) ...[
            const SizedBox(height: 12),
            Text(
              saveError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
    );

    final saveButton = FilledButton.icon(
      onPressed: saving ? null : save,
      icon: saving
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.save),
      label: Text(
        saving
            ? 'Saving...'
            : widget.isEditing
            ? 'Save Changes'
            : 'Add Product',
      ),
    );

    if (widget.asDialog) {
      return PopScope<bool>(
        canPop: !saving,
        child: AlertDialog(
          title: Text(title),
          scrollable: true,
          content: SizedBox(width: 400, child: form),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            saveButton,
          ],
        ),
      );
    }

    return PopScope<bool>(
      canPop: !saving,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [form, const SizedBox(height: 24), saveButton],
          ),
        ),
      ),
    );
  }
}
