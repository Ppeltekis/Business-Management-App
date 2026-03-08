class ProductItem {
  final String code;
  final String name;
  final double price;
  final int stock;
  final String supplier;

  ProductItem({
    required this.code,
    required this.name,
    required this.price,
    required this.stock,
    required this.supplier,
  });

  String get category {
    if (code.startsWith('W')) return 'Γυναικείο';
    if (code.startsWith('U')) return 'Unisex';
    if (code.startsWith('M')) return 'Ανδρικό';
    return 'Άγνωστο';
  }
}