import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../models/address.dart';
import '../../providers/delivery_provider.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _labelController = TextEditingController();
  final _streetController = TextEditingController();
  final _zoneController = TextEditingController();
  final _cityController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
  }

  void _requestLocationPermission() {
    // Simular solicitud de permisos de ubicación
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _getCurrentLocation();
      }
    });
  }

  void _getCurrentLocation() {
    // Simular obtención de ubicación actual
    setState(() {
      _isLoading = true;
    });
    
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _streetController.text = 'Av. Siempre Viva 742';
          _zoneController.text = 'Zona Norte';
          _cityController.text = 'La Paz';
        });
      }
    });
  }

  @override
  void dispose() {
    _labelController.dispose();
    _streetController.dispose();
    _zoneController.dispose();
    _cityController.dispose();
    super.dispose();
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
          'Confirmar ubicación de entrega',
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: AppColors.borderLight),
        ),
      ),
      body: Stack(
        children: [
          // Mapa interactivo
          _buildMapView(),
          
          // Barra de búsqueda superior
          Positioned(
            top: AppDimensions.paddingL,
            left: AppDimensions.paddingL,
            right: AppDimensions.paddingL,
            child: _buildSearchBar(),
          ),
          
          // Botón de ubicación actual
          Positioned(
            top: 80,
            right: AppDimensions.paddingL,
            child: _buildLocationButton(),
          ),
          
          // Bottom sheet con formulario
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomSheet(),
          ),
        ],
      ),
    );
  }

  Widget _buildMapView() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: BoxDecoration(
        color: AppColors.backgroundGrayLight,
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Stack(
        children: [
          // Mapa placeholder con Google Maps style
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryGreen.withOpacity(0.1),
                  AppColors.backgroundGrayLight,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  LucideIcons.map,
                  size: 60,
                  color: AppColors.primaryGreen,
                ),
                const SizedBox(height: AppDimensions.paddingL),
                Text(
                  'Google Maps',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingS),
                Text(
                  'Mapa interactivo con ubicación en tiempo real',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          // Pin central de ubicación
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColors.mapPinRed,
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.mapPinRed.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
          
          // Botón de zoom
          Positioned(
            bottom: AppDimensions.paddingL,
            right: AppDimensions.paddingL,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryGreen,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                LucideIcons.zoomIn,
                color: AppColors.backgroundWhite,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            LucideIcons.search,
            color: AppColors.textSecondary,
            size: 20,
          ),
          const SizedBox(width: AppDimensions.paddingM),
          Expanded(
            child: Text(
              'Buscar dirección...',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationButton() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primaryGreen,
              ),
            )
          : const Icon(
              LucideIcons.crosshair,
              color: AppColors.primaryGreen,
              size: 20,
            ),
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppDimensions.radiusXL),
          topRight: Radius.circular(AppDimensions.radiusXL),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Título con icono
            Row(
              children: [
                const Icon(
                  LucideIcons.mapPin,
                  color: AppColors.mapPinRed,
                  size: 24,
                ),
                const SizedBox(width: AppDimensions.paddingM),
                Text(
                  'Seleccionar ubicación',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingXL),
            
            // Tarjeta de dirección actual
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              decoration: BoxDecoration(
                color: AppColors.backgroundGrayLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                border: Border.all(color: AppColors.borderGray),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dirección de entrega',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingS),
                  Text(
                    _streetController.text.isEmpty 
                        ? 'Selecciona una ubicación en el mapa'
                        : _streetController.text,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (_zoneController.text.isNotEmpty)
                    Text(
                      '${_zoneController.text}, ${_cityController.text}',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.paddingXL),
            
            // Formulario de detalles
            Text(
              'Detalles de la dirección',
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingL),
            
            _buildTextField(
              controller: _labelController,
              label: 'Etiqueta (ej: Casa, Trabajo)',
              placeholder: 'Casa',
            ),
            const SizedBox(height: AppDimensions.paddingL),
            
            _buildTextField(
              controller: _streetController,
              label: 'Calle y número',
              placeholder: 'Av. Siempre Viva 742',
            ),
            const SizedBox(height: AppDimensions.paddingL),
            
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _zoneController,
                    label: 'Zona',
                    placeholder: 'Zona Norte',
                  ),
                ),
                const SizedBox(width: AppDimensions.paddingL),
                Expanded(
                  child: _buildTextField(
                    controller: _cityController,
                    label: 'Ciudad',
                    placeholder: 'La Paz',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingXL),
            
            // Botón confirmar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveAddress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  foregroundColor: AppColors.backgroundWhite,
                  padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingL),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                  ),
                ),
                child: Text(
                  'Confirmar dirección',
                  style: AppTextStyles.buttonLarge,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String placeholder,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingS),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: const BorderSide(color: AppColors.borderGray),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: const BorderSide(color: AppColors.primaryGreen, width: 2),
            ),
            contentPadding: const EdgeInsets.all(AppDimensions.paddingM),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Este campo es obligatorio';
            }
            return null;
          },
        ),
      ],
    );
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final address = Address(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        label: _labelController.text,
        street: _streetController.text,
        zone: _zoneController.text,
        city: _cityController.text,
        latitude: -16.5000, // Coordenadas de La Paz
        longitude: -68.1500,
        isDefault: false,
      );
      
      Provider.of<DeliveryProvider>(context, listen: false).addAddress(address);
      Navigator.pop(context);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Dirección guardada exitosamente',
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
    }
  }
}
