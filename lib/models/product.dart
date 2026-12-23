class Product {
  final int? id;

  final String name;

  final int currentStock;

  final int minimumStock;

  const Product({
    this.id,
    required this.name,
    required this.currentStock,
    required this.minimumStock,
  });

  bool get isOutOfStock => currentStock <= 0;

  bool get needsReorder => currentStock <= minimumStock;

  String get stockStatus {
    if (isOutOfStock) {
      return 'OUT OF STOCK';
    }

    if (needsReorder) {
      return 'REORDER';
    }

    return 'HEALTHY';
  }

  int get reorderGap {
    if (currentStock >= minimumStock) {
      return 0;
    }

    return minimumStock - currentStock;
  }

  Map<String, Object?> toMap({bool includeId = true}) {
    final map = <String, Object?>{
      'name': name,
      'current_stock': currentStock,
      'minimum_stock': minimumStock,
    };

    if (includeId && id != null) {
      map['id'] = id;
    }

    return map;
  }

  factory Product.fromMap(Map<String, Object?> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      currentStock: map['current_stock'] as int,
      minimumStock: map['minimum_stock'] as int,
    );
  }

  Product copyWith({
    int? id,
    String? name,
    int? currentStock,
    int? minimumStock,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      currentStock: currentStock ?? this.currentStock,
      minimumStock: minimumStock ?? this.minimumStock,
    );
  }
}
