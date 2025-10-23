import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../models/address.dart';
import '../../providers/delivery_provider.dart';
import 'add_address_screen.dart';

class AddressSelectorModal extends StatefulWidget {
  const AddressSelectorModal({super.key});

  @override
  State<AddressSelectorModal> createState() => _AddressSelectorModalState();
}

class _AddressSelectorModalState extends State<AddressSelectorModal> {
  @override
  void initState() {
    super.initState();
    // Inicializar direcciones si no existen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final deliveryProvider = context.read<DeliveryProvider>();
      if (deliveryProvider.addresses.isEmpty) {
        deliveryProvider.initializeAddresses();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppDimensions.radiusXL),
          topRight: Radius.circular(AppDimensions.radiusXL),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: AppDimensions.paddingM),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderGray,
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingXL),
            child: Row(
              children: [
                const Icon(
                  LucideIcons.mapPin,
                  color: AppColors.primaryGreen,
                  size: 24,
                ),
                const SizedBox(width: AppDimensions.paddingM),
                Text(
                  'Seleccionar dirección de entrega',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          
          // Lista de direcciones
          Consumer<DeliveryProvider>(
            builder: (context, deliveryProvider, child) {
              if (deliveryProvider.addresses.isEmpty) {
                return _buildEmptyState();
              }
              
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: deliveryProvider.addresses.length,
                itemBuilder: (context, index) {
                  final address = deliveryProvider.addresses[index];
                  final isSelected = deliveryProvider.selectedAddress?.id == address.id;
                  
                  return _buildAddressCard(address, isSelected, deliveryProvider);
                },
              );
            },
          ),
          
          // Botón agregar nueva dirección
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingXL),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _navigateToAddAddress(),
                icon: const Icon(
                  LucideIcons.plus,
                  color: AppColors.primaryGreen,
                ),
                label: Text(
                  'Agregar nueva dirección',
                  style: AppTextStyles.buttonMedium.copyWith(
                    color: AppColors.primaryGreen,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primaryGreen),
                  padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingL),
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
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
      child: Column(
        children: [
          const Icon(
            LucideIcons.mapPin,
            size: 60,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppDimensions.paddingL),
          Text(
            'No tienes direcciones guardadas',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            'Agrega tu primera dirección para continuar',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAddressCard(Address address, bool isSelected, DeliveryProvider deliveryProvider) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingXL,
        vertical: AppDimensions.paddingS,
      ),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryGreen.withOpacity(0.1) : AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(
          color: isSelected ? AppColors.primaryGreen : AppColors.borderGray,
          width: isSelected ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _selectAddress(address, deliveryProvider),
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            child: Row(
              children: [
                // Icono de ubicación
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryGreen : AppColors.backgroundGrayLight,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.mapPin,
                    color: isSelected ? AppColors.backgroundWhite : AppColors.textSecondary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppDimensions.paddingL),
                
                // Información de la dirección
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            address.label,
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isSelected ? AppColors.primaryGreen : AppColors.textPrimary,
                            ),
                          ),
                          if (address.isDefault) ...[
                            const SizedBox(width: AppDimensions.paddingS),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.paddingS,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryGreen,
                                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                              ),
                              child: Text(
                                'PREDETERMINADA',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.backgroundWhite,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: AppDimensions.paddingS),
                      Text(
                        address.street,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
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
                
                // Botón de selección
                if (isSelected)
                  const Icon(
                    LucideIcons.checkCircle,
                    color: AppColors.primaryGreen,
                    size: 24,
                  )
                else
                  const Icon(
                    LucideIcons.circle,
                    color: AppColors.borderGray,
                    size: 24,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _selectAddress(Address address, DeliveryProvider deliveryProvider) {
    deliveryProvider.setSelectedAddress(address);
    Navigator.pop(context);
  }

  void _navigateToAddAddress() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddAddressScreen(),
      ),
    );
  }
}
