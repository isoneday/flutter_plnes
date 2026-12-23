import 'package:flutter_app_day1/models/product.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';


class ProductDatabase {
  ProductDatabase._();

  static final ProductDatabase instance = ProductDatabase._();

  static const _databaseName = 'product_inventory.db';

  static const _databaseVersion = 1;

  static const _tableProducts = 'products';

  Future<Database>? _databaseFuture;

  Future<Database> get database {
    return _databaseFuture ??= _openDatabase();
  }

  Future<Database> _openDatabase() async {
    try {
      final databasePath = await getDatabasesPath();
      final path = join(databasePath, _databaseName);
      return await openDatabase(
        path,
        version: _databaseVersion,
        onCreate: _onCreate,
      );
    } catch (_) {
      _databaseFuture = null;
      rethrow;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableProducts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        current_stock INTEGER NOT NULL,
        minimum_stock INTEGER NOT NULL
      )
      ''');

    await _seedProducts(db);
  }

  Future<void> _seedProducts(Database db) async {
    final products = <Product>[
      const Product(name: 'Flour A', currentStock: 18, minimumStock: 20),
      const Product(name: 'Flour B', currentStock: 45, minimumStock: 20),
      const Product(name: 'Flour C', currentStock: 0, minimumStock: 15),
    ];

    for (final product in products) {
      await db.insert(_tableProducts, product.toMap(includeId: false));
    }
  }

  Future<int> insertProduct(Product product) async {
    final db = await database;

    return db.insert(_tableProducts, product.toMap(includeId: false));
  }

  Future<List<Product>> getProducts() async {
    final db = await database;

    final rows = await db.query(
      _tableProducts,
      orderBy: 'name COLLATE NOCASE ASC, id ASC',
    );

    return rows.map(Product.fromMap).toList();
  }

  Future<Product?> getProduct(int id) async {
    final db = await database;

    final rows = await db.query(
      _tableProducts,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (rows.isEmpty) {
      return null;
    }

    return Product.fromMap(rows.first);
  }

  Future<int> updateProduct(Product product) async {
    final id = product.id;

    if (id == null) {
      throw ArgumentError(
        'Product ID is required '
        'for update',
      );
    }

    final db = await database;

    return db.update(
      _tableProducts,
      product.toMap(includeId: false),
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteProduct(int id) async {
    final db = await database;

    return db.delete(_tableProducts, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Product>> searchProducts(String query) async {
    final text = query.trim();

    if (text.isEmpty) {
      return getProducts();
    }

    final db = await database;

    final rows = await db.query(
      _tableProducts,
      where: 'name LIKE ?',
      whereArgs: ['%$text%'],
      orderBy: 'name COLLATE NOCASE ASC, id ASC',
    );

    return rows.map(Product.fromMap).toList();
  }
}
