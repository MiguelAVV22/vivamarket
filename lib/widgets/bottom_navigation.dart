import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../constants/dimensions.dart';

class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.bottomNavHeight,
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        border: Border(
          top: BorderSide(
            color: AppColors.borderLight,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildNavItem(
            index: 0,
            icon: LucideIcons.home,
            label: 'Home',
            isActive: currentIndex == 0,
          ),
          _buildNavItem(
            index: 1,
            icon: LucideIcons.grid,
            label: 'Categorías',
            isActive: currentIndex == 1,
          ),
          _buildNavItem(
            index: 2,
            icon: LucideIcons.tag,
            label: 'Ofertas',
            isActive: currentIndex == 2,
          ),
          _buildNavItem(
            index: 3,
            icon: LucideIcons.heart,
            label: 'Favoritos',
            isActive: currentIndex == 3,
          ),
          _buildNavItem(
            index: 4,
            icon: LucideIcons.user,
            label: 'Perfil',
            isActive: currentIndex == 4,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingS),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isActive ? AppColors.primaryGreen : AppColors.textSecondary,
                size: AppDimensions.iconM,
              ),
              const SizedBox(height: AppDimensions.paddingXS),
              Text(
                label,
                style: AppTextStyles.caption.copyWith(
                  color: isActive ? AppColors.primaryGreen : AppColors.textSecondary,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
