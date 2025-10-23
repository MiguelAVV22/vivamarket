import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../services/data_service.dart';
import '../../providers/cart_provider.dart';

class RepeatOrdersScreen extends StatelessWidget {
  const RepeatOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = DataService.getOrders();
    
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            LucideIcons.arrowLeft,
            color: AppColors.textPrimary,
          ),
        ),
        title: Text(
          'Repetir pedidos anteriores',
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: AppColors.borderLight),
        ),
      ),
      body: orders.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return _buildOrderCard(context, order);
              },
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            LucideIcons.shoppingBag,
            size: 80,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppDimensions.paddingXL),
          Text(
            'No tienes pedidos anteriores',
            style: AppTextStyles.titleMedium,
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            'Realiza tu primera compra',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingXL),
          ElevatedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryGreen,
              foregroundColor: AppColors.backgroundWhite,
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingXL,
                vertical: AppDimensions.paddingL,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
              ),
            ),
            child: Text(
              'Comenzar a comprar',
              style: AppTextStyles.buttonLarge,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, order) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingL),
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(color: AppColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header del pedido
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.formattedDate,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingM,
                  vertical: AppDimensions.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
                child: Text(
                  '${order.quantities.fold(0, (sum, q) => sum + q)} productos',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.paddingM),
          
          // Lista de productos (mini)
          Row(
            children: order.products.take(3).map((product) {
              return Container(
                width: 40,
                height: 40,
                margin: const EdgeInsets.only(right: AppDimensions.paddingS),
                decoration: BoxDecoration(
                  color: AppColors.backgroundGrayLight,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
                child: const Icon(
                  LucideIcons.image,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
              );
            }).toList()
              ..addAll([
                if (order.products.length > 3)
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundGrayLight,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                    ),
                    child: Center(
                      child: Text(
                        '+${order.products.length - 3}',
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ]),
          ),
          const SizedBox(height: AppDimensions.paddingM),
          
          // Total y botón
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.formattedTotal,
                style: AppTextStyles.priceMedium,
              ),
              ElevatedButton(
                onPressed: () => _repeatOrder(context, order),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.backgroundWhite,
                  foregroundColor: AppColors.primaryGreen,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingL,
                    vertical: AppDimensions.paddingM,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                    side: const BorderSide(color: AppColors.primaryGreen),
                  ),
                ),
                child: Text(
                  'Repetir pedido',
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _repeatOrder(BuildContext context, dynamic order) {
    final cart = context.read<CartProvider>();
    
    // Agregar todos los productos del pedido al carrito
    for (int i = 0; i < order.products.length; i++) {
      cart.addToCart(order.products[i], order.quantities[i]);
    }
    
    // Mostrar mensaje de confirmación
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pedido agregado al carrito',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.backgroundWhite,
          ),
        ),
        backgroundColor: AppColors.primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        ),
      ),
    );
    
    // Navegar al carrito
    Navigator.pushNamed(context, '/cart');
  }
}
