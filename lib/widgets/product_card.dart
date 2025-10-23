import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../constants/dimensions.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        final isInCart = cart.isInCart(product.id);
        final quantity = cart.getQuantity(product.id);
        
        return GestureDetector(
          onTap: onTap,
          child: Container(
            width: AppDimensions.productCardWidth,
            height: AppDimensions.productCardHeight,
            margin: const EdgeInsets.only(right: AppDimensions.paddingM),
            decoration: BoxDecoration(
              color: AppColors.backgroundWhite,
              borderRadius: BorderRadius.circular(AppDimensions.radiusL),
              border: Border.all(
                color: AppColors.borderGray,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Imagen del producto
                Positioned(
                  top: AppDimensions.paddingM,
                  left: AppDimensions.paddingM,
                  right: AppDimensions.paddingM,
                  child: Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundGrayLight,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                      child: Image.asset(
                        product.image,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            LucideIcons.image,
                            color: AppColors.textSecondary,
                            size: AppDimensions.iconXL,
                          );
                        },
                      ),
                    ),
                  ),
                ),
                
                // Botón de agregar/quitar
                Positioned(
                  top: AppDimensions.paddingS,
                  right: AppDimensions.paddingS,
                  child: isInCart
                      ? _buildQuantityControls(context, cart, quantity)
                      : _buildAddButton(context, cart),
                ),
                
                // Información del producto
                Positioned(
                  bottom: AppDimensions.paddingM,
                  left: AppDimensions.paddingM,
                  right: AppDimensions.paddingM,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: AppTextStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppDimensions.paddingXS),
                      Text(
                        product.formattedPrice,
                        style: AppTextStyles.priceSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildAddButton(BuildContext context, CartProvider cart) {
    return GestureDetector(
      onTap: () => cart.addToCart(product),
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(
          color: AppColors.primaryGreen,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          LucideIcons.plus,
          color: AppColors.backgroundWhite,
          size: AppDimensions.iconS,
        ),
      ),
    );
  }
  
  Widget _buildQuantityControls(BuildContext context, CartProvider cart, int quantity) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        border: Border.all(
          color: AppColors.borderGray,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: quantity > 1
                ? () => cart.updateQuantity(product.id, quantity - 1)
                : () => cart.removeItem(product.id),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: quantity > 1 ? AppColors.backgroundGrayLight : AppColors.errorRed,
                shape: BoxShape.circle,
              ),
              child: Icon(
                quantity > 1 ? LucideIcons.minus : LucideIcons.trash2,
                color: quantity > 1 ? AppColors.textPrimary : AppColors.backgroundWhite,
                size: AppDimensions.iconS,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingS),
            child: Text(
              '$quantity',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => cart.updateQuantity(product.id, quantity + 1),
            child: Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: AppColors.primaryGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.plus,
                color: AppColors.backgroundWhite,
                size: AppDimensions.iconS,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
