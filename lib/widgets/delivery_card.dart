import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../constants/dimensions.dart';
import '../providers/delivery_provider.dart';
import '../models/order.dart';

class DeliveryCard extends StatelessWidget {
  final VoidCallback? onSchedulePressed;

  const DeliveryCard({
    super.key,
    this.onSchedulePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DeliveryProvider>(
      builder: (context, delivery, child) {
        if (!delivery.hasActiveDelivery) {
          return _buildNormalDeliveryCard();
        }
        
        return _buildActiveDeliveryCard(delivery.activeOrder!);
      },
    );
  }

  Widget _buildNormalDeliveryCard() {
    return Container(
      height: AppDimensions.deliveryCardHeight,
      margin: const EdgeInsets.all(AppDimensions.paddingL),
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.deliveryCardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(
          color: AppColors.borderGray,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.primaryGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.bike,
              color: AppColors.backgroundWhite,
              size: AppDimensions.iconL,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Pedido 7Bs',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Recibes en 10-25 min',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onSchedulePressed,
            style: TextButton.styleFrom(
              backgroundColor: AppColors.backgroundWhite,
              foregroundColor: AppColors.primaryGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                side: const BorderSide(color: AppColors.primaryGreen),
              ),
            ),
            child: const Text('programar'),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveDeliveryCard(Order order) {
    return Container(
      height: AppDimensions.deliveryCardHeightActive,
      margin: const EdgeInsets.all(AppDimensions.paddingL),
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(
          color: AppColors.borderGray,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            'Arriving between 4:06pm - 4:36pm',
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDeliveryStep(
                icon: LucideIcons.check,
                isCompleted: true,
                isActive: false,
              ),
              _buildDeliveryLine(isCompleted: true),
              _buildDeliveryStep(
                icon: LucideIcons.shoppingCart,
                isCompleted: true,
                isActive: false,
              ),
              _buildDeliveryLine(isCompleted: false),
              _buildDeliveryStep(
                icon: LucideIcons.bike,
                isCompleted: false,
                isActive: true,
              ),
              _buildDeliveryLine(isCompleted: false),
              _buildDeliveryStep(
                icon: LucideIcons.home,
                isCompleted: false,
                isActive: false,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryStep({
    required IconData icon,
    required bool isCompleted,
    required bool isActive,
  }) {
    Color iconColor;
    Color backgroundColor;
    
    if (isCompleted) {
      iconColor = AppColors.backgroundWhite;
      backgroundColor = AppColors.primaryGreen;
    } else if (isActive) {
      iconColor = AppColors.primaryGreen;
      backgroundColor = AppColors.backgroundWhite;
    } else {
      iconColor = AppColors.textSecondary;
      backgroundColor = AppColors.backgroundGrayLight;
    }

    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: isActive ? Border.all(color: AppColors.primaryGreen, width: 2) : null,
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: AppDimensions.iconS,
      ),
    );
  }

  Widget _buildDeliveryLine({required bool isCompleted}) {
    return Container(
      width: 20,
      height: 2,
      color: isCompleted ? AppColors.primaryGreen : AppColors.borderGray,
    );
  }
}
