import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../constants/dimensions.dart';
import '../providers/cart_provider.dart';
import '../providers/delivery_provider.dart';

class CartSummaryBar extends StatelessWidget {
  final VoidCallback? onTap;

  const CartSummaryBar({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer2<CartProvider, DeliveryProvider>(
      builder: (context, cart, delivery, child) {
        // Solo mostrar si hay productos en el carrito y no hay entrega activa
        if (cart.isEmpty || delivery.hasActiveDelivery) {
          return const SizedBox.shrink();
        }

        return Positioned(
          bottom: AppDimensions.bottomNavHeight + AppDimensions.paddingL,
          left: AppDimensions.paddingL,
          right: AppDimensions.paddingL,
          child: GestureDetector(
            onTap: onTap ?? () => Navigator.pushNamed(context, '/cart'),
            child: Container(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              decoration: BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryGreen.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.shoppingCart,
                    color: AppColors.backgroundWhite,
                    size: AppDimensions.iconL,
                  ),
                  const SizedBox(width: AppDimensions.paddingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${cart.totalItems} productos',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.backgroundWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          cart.total.toStringAsFixed(2),
                          style: AppTextStyles.titleMedium.copyWith(
                            color: AppColors.backgroundWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    LucideIcons.chevronRight,
                    color: AppColors.backgroundWhite,
                    size: AppDimensions.iconL,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
