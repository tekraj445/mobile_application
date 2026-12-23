class Craft {
  final String name;
  final String category;
  final String artisan;
  final int price;
  final int stock;
  final String image;

  const Craft({
    required this.name,
    required this.category,
    required this.artisan,
    required this.price,
    required this.stock,
    required this.image,
  });

  /// Price with thousands separators, e.g. "Rs. 6,500".
  String get formattedPrice {
    final digits = price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+$)'),
      (_) => ',',
    );
    return "Rs. $digits";
  }
}
