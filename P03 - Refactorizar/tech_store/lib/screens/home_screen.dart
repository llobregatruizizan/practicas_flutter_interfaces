
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';
import '../widgets/primary_button.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_dimensions.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final Function(int) toggleFavorite;
  final VoidCallback onExploreCatalog;

  const HomeScreen({
    super.key,
    required this.products,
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
          'Hola, bienvenido',
          style: AppTextStyles.welcomeTitle,
        ),
        const SizedBox(height: AppDimensions.spacing6),
        const Text(
          'Descubre productos para tu día a día.',
          style: AppTextStyles.welcomeSubtitle,
        ),
        const SizedBox(height: AppDimensions.spacing20),

        // Banner principal.
        Container(
          padding: AppDimensions.bannerPadding,
          decoration: BoxDecoration(
            color: AppColors.bannerBackground,
            borderRadius: BorderRadius.circular(
              AppDimensions.bannerRadius,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'La tecnología que\nva contigo',
                style: AppTextStyles.bannerTitle,
              ),
              const SizedBox(height: AppDimensions.spacing8),
              const Text(
                'Encuentra tus próximos productos favoritos.',
                style: AppTextStyles.bannerSubtitle,
              ),
              const SizedBox(height: AppDimensions.spacing16),

              PrimaryButton(
                label: 'Explorar catálogo',
                icon: Icons.storefront_outlined,
                onPressed: onExploreCatalog,
              ),
            ],
          ),
        ),

        const SizedBox(height: AppDimensions.spacing26),

        // Encabezado de sección.
        SectionTitle(
          title: 'Productos destacados',
          trailing: TextButton(
            onPressed: onExploreCatalog,
            child: const Text(
              'Ver todos',
              style: AppTextStyles.textButton,
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.spacing8),

        // Tarjetas de productos destacados.
        ...products.take(2).map(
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
