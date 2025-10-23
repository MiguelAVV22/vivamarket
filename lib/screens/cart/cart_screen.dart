import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'VivaMarket',
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.primaryGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: AppColors.borderLight),
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.isEmpty) {
            return _buildEmptyCart(context);
          }
          
          return Column(
            children: [
              // Tarjeta de descuento
              _buildDiscountCard(cart),
              
              // Lista de productos
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(AppDimensions.paddingL),
                  children: [
                    Text(
                      'Productos en tu carrito (${cart.totalItems})',
                      style: AppTextStyles.titleSmall,
                    ),
                    const SizedBox(height: AppDimensions.paddingL),
                    
                    ...cart.items.map((item) => _buildCartItem(context, item)),
                  ],
                ),
              ),
              
              // Resumen y botón
              _buildSummary(context, cart),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            LucideIcons.shoppingCart,
            size: 80,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppDimensions.paddingXL),
          Text(
            'Tu carrito está vacío',
            style: AppTextStyles.titleMedium,
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            'Agrega productos para continuar',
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

  Widget _buildDiscountCard(CartProvider cart) {
    if (cart.hasDiscount) {
      return Container(
        margin: const EdgeInsets.all(AppDimensions.paddingL),
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        decoration: BoxDecoration(
          color: AppColors.secondaryYellow,
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        ),
        child: Row(
          children: [
            const Icon(
              LucideIcons.check,
              color: AppColors.primaryGreen,
              size: AppDimensions.iconL,
            ),
            const SizedBox(width: AppDimensions.paddingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '¡Descuento aplicado!',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Has obtenido un descuento del 3% en tu compra',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    } else {
      final remaining = 100.0 - cart.subtotal;
      if (remaining > 0) {
        return Container(
          margin: const EdgeInsets.all(AppDimensions.paddingL),
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          decoration: BoxDecoration(
            gradient: AppColors.greenLightGradient,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            border: const Border(
              left: BorderSide(color: AppColors.primaryGreen, width: 4),
            ),
          ),
          child: Row(
            children: [
              const Text('🎉', style: TextStyle(fontSize: 24)),
              const SizedBox(width: AppDimensions.paddingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '¡Obtén descuento!',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primaryGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Agregar Bs ${remaining.toStringAsFixed(2)} más para obtener un descuento del 3%',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }
    }
    
    return const SizedBox.shrink();
  }

  Widget _buildCartItem(BuildContext context, dynamic cartItem) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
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
      child: Row(
        children: [
          // Imagen del producto
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.backgroundGrayLight,
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              child: Image.asset(
                cartItem.product.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    LucideIcons.image,
                    color: AppColors.textSecondary,
                  );
                },
              ),
            ),
          ),
          
          const SizedBox(width: AppDimensions.paddingL),
          
          // Información del producto
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.product.name,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimensions.paddingXS),
                Text(
                  cartItem.product.formattedPrice,
                  style: AppTextStyles.priceMedium,
                ),
              ],
            ),
          ),
          
          // Controles de cantidad
          _buildQuantityControls(context, cartItem),
        ],
      ),
    );
  }

  Widget _buildQuantityControls(BuildContext context, dynamic cartItem) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Row(
          children: [
            GestureDetector(
              onTap: cartItem.quantity > 1
                  ? () => cart.updateQuantity(cartItem.product.id, cartItem.quantity - 1)
                  : () => cart.removeItem(cartItem.product.id),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: cartItem.quantity > 1 ? AppColors.backgroundGrayLight : AppColors.errorRed,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  cartItem.quantity > 1 ? LucideIcons.minus : LucideIcons.trash2,
                  color: cartItem.quantity > 1 ? AppColors.textPrimary : AppColors.backgroundWhite,
                  size: AppDimensions.iconS,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
              child: Text(
                '${cartItem.quantity}',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => cart.updateQuantity(cartItem.product.id, cartItem.quantity + 1),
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
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummary(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        border: Border(
          top: BorderSide(color: AppColors.borderLight),
        ),
      ),
      child: Column(
        children: [
          // Resumen
          Text(
            'Resumen',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingM),
          
          _buildSummaryRow('Productos', cart.subtotal),
          _buildSummaryRow('Envío', cart.shipping),
          _buildSummaryRow('Subtotal', cart.subtotal + cart.shipping),
          
          if (cart.hasDiscount)
            _buildSummaryRow(
              'Descuento (3%)',
              -cart.discount,
              isDiscount: true,
            ),
          
          const Divider(),
          
          _buildSummaryRow(
            'Total',
            cart.total,
            isTotal: true,
          ),
          
          const SizedBox(height: AppDimensions.paddingL),
          
          // Botón proceder al pago
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/checkout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
                foregroundColor: AppColors.backgroundWhite,
                padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingL),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                ),
              ),
              child: Text(
                'Proceder al pago',
                style: AppTextStyles.buttonLarge,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double value, {bool isDiscount = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingXS),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.bodyMedium,
          ),
          Text(
            'Bs ${value.toStringAsFixed(2)}',
            style: isTotal
                ? AppTextStyles.priceLarge
                : isDiscount
                    ? AppTextStyles.bodyMedium.copyWith(color: AppColors.primaryGreen)
                    : AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
