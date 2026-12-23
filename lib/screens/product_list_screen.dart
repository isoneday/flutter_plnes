import 'package:flutter/material.dart';
import 'package:flutter_app_day1/data/product_database.dart';
import 'package:flutter_app_day1/models/product.dart';
import 'package:flutter_app_day1/screens/product_detail_screen.dart';
import 'package:flutter_app_day1/screens/product_form_screen.dart';
import 'package:flutter_app_day1/storage/app_preferences.dart';
import 'package:flutter_app_day1/widgets/product_card.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final searchController = TextEditingController();
  List<Product> products = [];
  bool loading = true;
  bool initialized = false;
  bool savingPreference = false;
  bool lowStockOnly = false;
  String? errorMessage;
  int _loadRequest = 0;

  SortMode sortMode = SortMode.name;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Local Product Inventory")),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: initialized && !savingPreference ? addProduct : null,
        label: Text("Add Product"),
        icon: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: searchController,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  labelText: "Search Product",
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: searchController.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear Search',
                          onPressed: () {
                            searchController.clear();
                            loadProducts();
                          },
                          icon: Icon(Icons.clear),
                        ),
                ),
                onChanged: (value) => loadProducts(),
              ),
            ),
            SwitchListTile(
              title: Text("Low Stock Only"),
              subtitle: Text("Show Reorder / out of stock items"),
              value: lowStockOnly,
              onChanged: initialized && !savingPreference
                  ? setLowStockOnly
                  : null,
            ),
            Row(
              children: [
                Icon(Icons.sort),
                SizedBox(width: 12),
                Text("sort by"),
                SizedBox(width: 16),
                Expanded(
                  child: DropdownButton<SortMode>(
                    value: sortMode,
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(
                        value: SortMode.name,
                        child: Text("A-Z", overflow: TextOverflow.ellipsis),
                      ),
                      DropdownMenuItem(
                        value: SortMode.stock,
                        child: Text(
                          "Stock (low-high)",
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                    onChanged: initialized && !savingPreference
                        ? (value) {
                            if (value != null) setSortMode(value);
                          }
                        : null,
                  ),
                ),
              ],
            ),
            Divider(height: 1),
            Expanded(child: buildBody()),
          ],
        ),
      ),
    );
  }

  Future<void> addProduct() async {
    final changed = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProductFormScreen()),
    );
    if (changed == true && mounted) await loadProducts();
  }

  Future<void> initialize() async {
    setState(() {
      loading = true;
      errorMessage = null;
    });
    try {
      final savedFilter = await AppPreferences.instance.getLowStockOnly();
      final savedSort = await AppPreferences.instance.getSortMode();
      if (!mounted) return;
      setState(() {
        lowStockOnly = savedFilter;
        sortMode = savedSort;
        initialized = true;
      });
      await loadProducts();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        loading = false;
        errorMessage = "Initializetion failed: $error";
      });
    }
  }

  Future<void> loadProducts() async {
    if (!mounted) return;
    final request = ++_loadRequest;
    setState(() {
      loading = true;
      errorMessage = null;
    });
    try {
      final query = searchController.text.trim();
      final db = ProductDatabase.instance;
      final loaded = query.isEmpty
          ? await db.getProducts()
          : await db.searchProducts(query);

      if (!mounted || request != _loadRequest) return;
      final visible = lowStockOnly
          ? loaded.where((product) => product.needsReorder).toList()
          : loaded;

      if (sortMode == SortMode.stock) {
        visible.sort((a, b) {
          final byStock = a.currentStock.compareTo(b.currentStock);
          if (byStock != 0) return byStock;
          final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
          return byName != 0 ? byName : a.id!.compareTo(b.id!);
        });
      }

      setState(() {
        products = visible;
        loading = false;
      });
    } catch (error) {
      if (!mounted || request != _loadRequest) return;
      setState(() {
        loading = false;
        errorMessage = "Failed to load products : $error";
      });
    }
  }

  Widget buildBody() {
    if (loading) {
      return Center(child: CircularProgressIndicator());
    }
    if (errorMessage != null) {
      return Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Icon(Icons.error_outline, size: 48),
              SizedBox(height: 12),
              Text(errorMessage!, textAlign: TextAlign.end),
              SizedBox(height: 16),
              FilledButton(
                onPressed: initialized ? loadProducts : initialize,
                child: Text("Retry"),
              ),
            ],
          ),
        ),
      );
    }
    if (products.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Icon(Icons.inventory_2_outlined, size: 56),
              SizedBox(height: 12),
              Text("No products yet"),
            ],
          ),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: loadProducts,
      child: ListView.builder(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16, 15, 16, 50),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            product: product,
            onTap: () => openDetail(product),
          );
        },
      ),
    );
  }

  Future<void> setLowStockOnly(bool value) async {
    if (savingPreference) return;
    setState(() => savingPreference = true);
    try {
      await AppPreferences.instance.setLowStockOnly(value);
      if (!mounted) return;
      setState(() => lowStockOnly = value);
      await loadProducts();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save preference: $error')),
      );
    } finally {
      if (mounted) setState(() => savingPreference = false);
    }
  }

  Future<void> setSortMode(SortMode value) async {
    if (savingPreference) return;
    setState(() => savingPreference = true);
    try {
      await AppPreferences.instance.setSortMode(value);
      if (!mounted) return;
      setState(() => sortMode = value);
      await loadProducts();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save sort preference: $error')),
      );
    } finally {
      if (mounted) setState(() => savingPreference = false);
    }
  }

  Future<void> openDetail(Product product) async {
    final changed = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
    if (changed == true && mounted) await loadProducts();
  }
}
