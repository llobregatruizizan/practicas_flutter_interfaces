
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_dimensions.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      elevation: 0,
      margin: AppDimensions.cardMargin,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.cardRadius,
        ),
        side: const BorderSide(
          color: AppColors.border,
        ),
      ),
      child: ListTile(
        contentPadding: AppDimensions.cardPadding,
        leading: Container(
          width: AppDimensions.productImageSize,
          height: AppDimensions.productImageSize,
          decoration: BoxDecoration(
            color: product.color,
            borderRadius: BorderRadius.circular(
              AppDimensions.productIconRadius,
            ),
          ),
          child: Icon(
            product.icon,
            size: AppDimensions.productIconSize,
            color: AppColors.productIcon,
          ),
        ),
        title: Text(
          product.name,
          style: AppTextStyles.productTitle,
        ),
        subtitle: Text(
          '${product.category} · ${product.description}\n€${product.price.toStringAsFixed(2)}',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.productSubtitle,
        ),
        trailing: IconButton(
          onPressed: onToggleFavorite,
          icon: Icon(
            isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            color: isFavorite
                ? AppColors.favorite
                : AppColors.notFavorite,
          ),
        ),
      ),
    );
  }
}
