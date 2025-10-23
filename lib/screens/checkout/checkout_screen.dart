import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../providers/cart_provider.dart';
import '../../providers/delivery_provider.dart';
import 'address_selector_modal.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedPaymentMethod = 'qr';
  bool _isExpressDelivery = false;

  @override
  void initState() {
    super.initState();
    context.read<DeliveryProvider>().initializeAddresses();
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
          'Pagar',
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: AppColors.borderLight),
        ),
      ),
      body: Consumer2<CartProvider, DeliveryProvider>(
        builder: (context, cart, delivery, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Método de pago
                _buildPaymentMethodSection(),
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Dirección de entrega
                _buildDeliveryAddressSection(delivery),
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Tipo de entrega
                _buildDeliveryTypeSection(),
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Resumen de pago
                _buildPaymentSummary(cart, delivery),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomButton(),
    );
  }

  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Método de pago',
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingL),
        Row(
          children: [
            Expanded(
              child: _buildPaymentOption(
                icon: LucideIcons.qrCode,
                title: 'QR',
                isSelected: _selectedPaymentMethod == 'qr',
                onTap: () => setState(() => _selectedPaymentMethod = 'qr'),
              ),
            ),
            const SizedBox(width: AppDimensions.paddingL),
            Expanded(
              child: _buildPaymentOption(
                icon: LucideIcons.creditCard,
                title: 'Tarjeta',
                isSelected: _selectedPaymentMethod == 'card',
                onTap: () => setState(() => _selectedPaymentMethod = 'card'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentOption({
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryGreen.withOpacity(0.1) : AppColors.backgroundWhite,
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : AppColors.borderGray,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primaryGreen : AppColors.textSecondary,
              size: AppDimensions.iconXL,
            ),
            const SizedBox(height: AppDimensions.paddingS),
            Text(
              title,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isSelected ? AppColors.primaryGreen : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryAddressSection(DeliveryProvider delivery) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dirección de entrega',
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingL),
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          decoration: BoxDecoration(
            color: AppColors.backgroundGrayLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            border: Border.all(color: AppColors.borderGray),
          ),
          child: Row(
            children: [
              const Icon(
                LucideIcons.home,
                color: AppColors.primaryGreen,
                size: AppDimensions.iconL,
              ),
              const SizedBox(width: AppDimensions.paddingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      delivery.selectedAddress?.street ?? 'Av. Siempre Viva 742',
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      delivery.selectedAddress?.fullAddress ?? 'Zona Norte, La Paz',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => _showAddressSelector(context),
                child: Text(
                  'Cambiar',
                  style: AppTextStyles.linkMedium,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tipo de entrega',
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingL),
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            border: Border.all(color: AppColors.borderGray),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Envío',
                        style: AppTextStyles.bodyMedium,
                      ),
                      Text(
                        'Bs 7.00',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'cambiar',
                      style: AppTextStyles.linkMedium,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Envío express (30 min)',
                        style: AppTextStyles.bodyMedium,
                      ),
                      Text(
                        'Bs 15.00',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  Switch(
                    value: _isExpressDelivery,
                    onChanged: (value) {
                      setState(() => _isExpressDelivery = value);
                      context.read<DeliveryProvider>().setExpressDelivery(value);
                    },
                    activeColor: AppColors.primaryGreen,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentSummary(CartProvider cart, DeliveryProvider delivery) {
    final shipping = delivery.isExpressDelivery ? 15.0 : 7.0;
    final total = cart.subtotal + shipping - cart.discount;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Resumen de pago',
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingL),
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          decoration: BoxDecoration(
            color: AppColors.backgroundGrayLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          ),
          child: Column(
            children: [
              _buildSummaryRow('Productos', cart.subtotal),
              _buildSummaryRow('Envío', shipping),
              if (cart.hasDiscount)
                _buildSummaryRow('Descuento (3%)', -cart.discount, isDiscount: true),
              const Divider(),
              _buildSummaryRow('Total', total, isTotal: true),
            ],
          ),
        ),
      ],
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
          onPressed: () => _processPayment(),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: AppColors.backgroundWhite,
            padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingL),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            ),
          ),
          child: Text(
            'Pagar',
            style: AppTextStyles.buttonLarge,
          ),
        ),
      ),
    );
  }


  Widget _buildAddressSelector() {
    return Consumer<DeliveryProvider>(
      builder: (context, delivery, child) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
          decoration: const BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppDimensions.radiusXL),
              topRight: Radius.circular(AppDimensions.radiusXL),
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingL),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Seleccionar una dirección',
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(LucideIcons.x),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
                  itemCount: delivery.addresses.length,
                  itemBuilder: (context, index) {
                    final address = delivery.addresses[index];
                    final isSelected = delivery.selectedAddress?.id == address.id;
                    
                    return Container(
                      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
                      padding: const EdgeInsets.all(AppDimensions.paddingL),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryGreen.withOpacity(0.1) : AppColors.backgroundWhite,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                        border: Border.all(
                          color: isSelected ? AppColors.primaryGreen : AppColors.borderGray,
                        ),
                      ),
                      child: Row(
                        children: [
                          Radio<String>(
                            value: address.id,
                            groupValue: delivery.selectedAddress?.id,
                            onChanged: (value) {
                              delivery.setSelectedAddress(address);
                            },
                            activeColor: AppColors.primaryGreen,
                          ),
                          const SizedBox(width: AppDimensions.paddingM),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  address.label,
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  address.street,
                                  style: AppTextStyles.bodySmall,
                                ),
                                Text(
                                  '${address.zone}, ${address.city}',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            LucideIcons.moreVertical,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingL),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/add-address');
                    },
                    icon: const Icon(LucideIcons.plus),
                    label: const Text('Agregar nueva dirección'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: AppColors.backgroundWhite,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _processPayment() {
    Navigator.pushNamed(context, '/processing-payment');
  }

  void _showAddressSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddressSelectorModal(),
    );
  }
}
