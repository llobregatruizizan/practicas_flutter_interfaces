
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';
import '../widgets/primary_button.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_dimensions.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Product> favoriteProducts;
  final Set<int> favoriteIds;
  final Function(int) toggleFavorite;
  final VoidCallback onExploreCatalog;

  const FavoritesScreen({
    super.key,
    required this.favoriteProducts,
    required this.favoriteIds,
    required this.toggleFavorite,
    required this.onExploreCatalog,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppDimensions.screenPadding,
      children: [
        const Text(
          'Tus favoritos',
          style: AppTextStyles.pageTitle,
        ),
        const SizedBox(height: AppDimensions.spacing6),
        const Text(
          'Aquí encontrarás los productos que has guardado.',
          style: AppTextStyles.pageSubtitle,
        ),
        const SizedBox(height: AppDimensions.spacing22),

        // Si no hay productos favoritos.
        if (favoriteProducts.isEmpty)
          Container(
            padding: AppDimensions.emptyPadding,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                AppDimensions.emptyRadius,
              ),
              border: Border.all(
                color: AppColors.border,
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.favorite_border_rounded,
                  size: AppDimensions.emptyIconSize,
                  color: AppColors.emptyFavorite,
                ),
                const SizedBox(height: AppDimensions.spacing12),
                const Text(
                  'Todavía no tienes favoritos',
                  style: AppTextStyles.emptyTitle,
                ),
                const SizedBox(height: AppDimensions.spacing6),
                const Text(
                  'Pulsa el corazón de un producto para guardarlo aquí.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.emptySubtitle,
                ),
                const SizedBox(height: AppDimensions.spacing16),

                PrimaryButton(
                  label: 'Ir al catálogo',
                  icon: Icons.storefront_outlined,
                  onPressed: onExploreCatalog,
                ),
              ],
            ),
          )

        // Si hay productos favoritos.
        else ...[
          SectionTitle(
            title: 'Productos guardados',
            trailing: Text(
              '${favoriteProducts.length} productos',
              style: AppTextStyles.counter,
            ),
          ),

          const SizedBox(height: AppDimensions.spacing10),

          // Tarjetas de productos favoritos.
          ...favoriteProducts.map(
            (product) => ProductCard(
              product: product,
              isFavorite: favoriteIds.contains(product.id),
              onToggleFavorite: () => toggleFavorite(product.id),
            ),
          ),
        ],
      ],
    );
  }
}
