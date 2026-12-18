
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';
import '../widgets/primary_button.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_dimensions.dart';

class ProductsScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final Function(int) toggleFavorite;
  final VoidCallback onViewFavorites;

  const ProductsScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.toggleFavorite,
    required this.onViewFavorites,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppDimensions.screenPadding,
      children: [
        const Text(
          'Todos los productos',
          style: AppTextStyles.pageTitle,
        ),
        const SizedBox(height: AppDimensions.spacing6),
        const Text(
          'Encuentra el producto que mejor se adapta a ti.',
          style: AppTextStyles.pageSubtitle,
        ),
        const SizedBox(height: AppDimensions.spacing16),

        PrimaryButton(
          label: 'Ver mis favoritos',
          icon: Icons.favorite_border_rounded,
          onPressed: onViewFavorites,
        ),

        const SizedBox(height: AppDimensions.spacing22),

        SectionTitle(
          title: 'Catálogo completo',
          trailing: Text(
            '${products.length} productos',
            style: AppTextStyles.counter,
          ),
        ),

        const SizedBox(height: AppDimensions.spacing10),

        // Tarjetas de todos los productos.
        ...products.map(
          (product) => ProductCard(
            product: product,
            isFavorite: favoriteIds.contains(product.id),
            onToggleFavorite: () => toggleFavorite(product.id),
          ),
        ),
      ],
    );
  }
}
