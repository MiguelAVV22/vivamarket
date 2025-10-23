import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../providers/delivery_provider.dart';
import '../../providers/cart_provider.dart';
import '../../models/order.dart';

class DeliveryStatusScreen extends StatefulWidget {
  const DeliveryStatusScreen({super.key});

  @override
  State<DeliveryStatusScreen> createState() => _DeliveryStatusScreenState();
}

class _DeliveryStatusScreenState extends State<DeliveryStatusScreen> {
  @override
  void initState() {
    super.initState();
    _startDelivery();
  }

  void _startDelivery() {
    // Simular inicio de entrega
    final delivery = context.read<DeliveryProvider>();
    final cart = context.read<CartProvider>();
    
    // Crear orden simulada
    final order = Order(
      id: '1',
      products: cart.items.map((item) => item.product).toList(),
      quantities: cart.items.map((item) => item.quantity).toList(),
      total: cart.total,
      deliveryAddress: delivery.selectedAddress!,
      orderDate: DateTime.now(),
      status: OrderStatus.confirmed,
      deliveryTime: '4:06pm - 4:36pm',
      deliveryPersonName: 'Juan Pérez',
      deliveryPersonRating: 4.8,
    );
    
    delivery.startDelivery(order);
  }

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
          'Estado de tu pedido',
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: AppColors.borderLight),
        ),
      ),
      body: Consumer<DeliveryProvider>(
        builder: (context, delivery, child) {
          if (delivery.activeOrder == null) {
            return const Center(
              child: Text('No hay pedido activo'),
            );
          }
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            child: Column(
              children: [
                // Mapa del repartidor
                _buildDeliveryMap(),
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Información de entrega
                _buildDeliveryInfo(delivery.activeOrder!),
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Datos del repartidor
                _buildDeliveryPerson(delivery.activeOrder!),
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Progreso de entrega
                _buildDeliveryProgress(),
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Resumen del pedido
                _buildOrderSummary(delivery.activeOrder!),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomButton(),
    );
  }

  Widget _buildDeliveryMap() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.backgroundGrayLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Stack(
        children: [
          // Mapa placeholder
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  LucideIcons.map,
                  size: 40,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: AppDimensions.paddingS),
                Text(
                  'Mapa de entrega',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Pin del repartidor
          const Positioned(
            left: 50,
            top: 50,
            child: Icon(
              LucideIcons.bike,
              color: AppColors.primaryGreen,
              size: 24,
            ),
          ),
          // Pin de destino
          const Positioned(
            right: 50,
            bottom: 50,
            child: Icon(
              LucideIcons.home,
              color: AppColors.errorRed,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryInfo(Order order) {
    return Container(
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
            size: AppDimensions.iconXXL,
          ),
          const SizedBox(width: AppDimensions.paddingL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pedido confirmado',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingS),
                Text(
                  'Tu pedido está en camino',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: AppDimensions.paddingS),
                Text(
                  'Llegará entre ${order.deliveryTime}',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryPerson(Order order) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: AppColors.backgroundGrayLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.user,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.deliveryPersonName ?? 'Juan Pérez',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.star,
                      color: AppColors.warningOrange,
                      size: 16,
                    ),
                    const SizedBox(width: AppDimensions.paddingXS),
                    Text(
                      '${order.deliveryPersonRating ?? 4.8}',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  LucideIcons.phone,
                  color: AppColors.primaryGreen,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  LucideIcons.messageCircle,
                  color: AppColors.primaryGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Progreso de entrega',
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingL),
        Row(
          children: [
            _buildProgressStep(
              icon: LucideIcons.check,
              label: 'Pedido confirmado',
              isCompleted: true,
              timeText: 'Hace 5 min',
            ),
            _buildProgressLine(isCompleted: true),
            _buildProgressStep(
              icon: LucideIcons.shoppingCart,
              label: 'Preparando',
              isCompleted: true,
              timeText: 'Hace 2 min',
            ),
            _buildProgressLine(isCompleted: false),
            _buildProgressStep(
              icon: LucideIcons.bike,
              label: 'En camino',
              isCompleted: false,
              isActive: true,
              timeText: 'Tiempo estimado: 15-20 min',
            ),
            _buildProgressLine(isCompleted: false),
            _buildProgressStep(
              icon: LucideIcons.home,
              label: 'Entregado',
              isCompleted: false,
              timeText: 'Pendiente',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressStep({
    required IconData icon,
    required String label,
    required bool isCompleted,
    bool isActive = false,
    String? timeText,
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

    return Expanded(
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
              border: isActive ? Border.all(color: AppColors.primaryGreen, width: 2) : null,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: AppDimensions.iconM,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            label,
            style: AppTextStyles.caption,
            textAlign: TextAlign.center,
          ),
          if (timeText != null) ...[
            const SizedBox(height: 4),
            Text(
              timeText,
              style: AppTextStyles.bodySmall.copyWith(
                color: isCompleted
                    ? AppColors.primaryGreen
                    : isActive
                        ? AppColors.primaryGreen
                        : AppColors.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProgressLine({required bool isCompleted}) {
    return Container(
      width: 20,
      height: 2,
      color: isCompleted ? AppColors.primaryGreen : AppColors.borderGray,
    );
  }

  Widget _buildOrderSummary(Order order) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.backgroundGrayLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resumen del pedido',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingL),
          ...order.products.asMap().entries.map((entry) {
            final index = entry.key;
            final product = entry.value;
            final quantity = order.quantities[index];
            
            return Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.paddingS),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundWhite,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                    ),
                    child: const Icon(
                      LucideIcons.image,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.paddingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: AppTextStyles.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'Cantidad: $quantity',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    product.formattedPrice,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                order.formattedTotal,
                style: AppTextStyles.priceMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        border: Border(
          top: BorderSide(color: AppColors.borderLight),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: AppColors.backgroundWhite,
            padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingL),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            ),
          ),
          child: Text(
            'Volver al inicio',
            style: AppTextStyles.buttonLarge,
          ),
        ),
      ),
    );
  }
}
