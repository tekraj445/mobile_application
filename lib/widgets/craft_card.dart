import 'package:material_ui/material_ui.dart';
import 'package:mobileapplicationapp/widgets/auth_widgets.dart';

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

class CraftCard extends StatelessWidget {
  static const _imageHeight = 136.0;

  final Craft craft;

  const CraftCard({super.key, required this.craft});

  /// Card height, growing with the user's text size so nothing overflows.
  static double heightOf(BuildContext context) =>
      _imageHeight + MediaQuery.textScalerOf(context).scale(140);

  @override
  Widget build(BuildContext context) {
    final lowStock = craft.stock <= 2;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: _imageHeight,
            width: double.infinity,
            child: Image.asset(craft.image, fit: BoxFit.contain),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    craft.category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brand,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    craft.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "By ${craft.artisan}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.muted,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          craft.formattedPrice,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                      Text(
                        "${craft.stock} left",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: lowStock
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: lowStock
                              ? AppColors.brand
                              : const Color(0xFF9E9E9E),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
