import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../models/product.dart';
import '../../providers/cart_provider.dart';
import '../../services/data_service.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final int _quantity = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Stack(
        children: [
          // Imagen del producto
          _buildProductImage(),
          
          // Header con botón back
          Positioned(
            top: MediaQuery.of(context).padding.top + AppDimensions.paddingL,
            left: AppDimensions.paddingL,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.backgroundWhite,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  LucideIcons.arrowLeft,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
          
          // Botón zoom
          Positioned(
            top: MediaQuery.of(context).padding.top + AppDimensions.paddingL,
            right: AppDimensions.paddingL,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.backgroundWhite,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                LucideIcons.zoomIn,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          
          // Contenido inferior
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: 380,
      width: double.infinity,
      color: AppColors.backgroundGrayLight,
      child: Stack(
        children: [
          Center(
            child: Image.asset(
              widget.product.image,
              width: 380,
              height: 380,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  LucideIcons.image,
                  size: 100,
                  color: AppColors.textSecondary,
                );
              },
            ),
          ),
          
          // Indicadores de galería
          Positioned(
            bottom: AppDimensions.paddingL,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: index == 0 ? AppColors.textPrimary : AppColors.borderGray,
                    shape: BoxShape.circle,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomContent() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppDimensions.radiusXL),
          topRight: Radius.circular(AppDimensions.radiusXL),
        ),
      ),
      child: Column(
        children: [
          // Información del producto
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingXL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.product.name,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingS),
                Row(
                  children: [
                    Text(
                      widget.product.weight,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      widget.product.formattedPricePerUnit,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingM),
                Text(
                  widget.product.formattedPrice,
                  style: AppTextStyles.priceLarge,
                ),
              ],
            ),
          ),
          
          // Tabs
          TabBar(
            controller: _tabController,
            labelColor: AppColors.primaryGreen,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primaryGreen,
            tabs: const [
              Tab(text: 'Otros productos'),
              Tab(text: 'Información'),
            ],
          ),
          
          // Contenido de tabs
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSimilarProducts(),
                _buildProductInfo(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimilarProducts() {
    final similarProducts = DataService.getProductsByCategory(widget.product.category)
        .where((p) => p.id != widget.product.id)
        .take(5)
        .toList();
    
    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      scrollDirection: Axis.horizontal,
      itemCount: similarProducts.length,
      itemBuilder: (context, index) {
        final product = similarProducts[index];
        return Container(
          width: 100,
          margin: const EdgeInsets.only(right: AppDimensions.paddingM),
          child: Column(
            children: [
              Container(
                width: 80,
                height: 80,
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
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.paddingS),
              Text(
                product.name,
                style: AppTextStyles.caption,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.paddingXS),
              Text(
                product.formattedPrice,
                style: AppTextStyles.priceSmall,
              ),
              const SizedBox(height: AppDimensions.paddingS),
              GestureDetector(
                onTap: () => context.read<CartProvider>().addToCart(product),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.plus,
                    color: AppColors.backgroundWhite,
                    size: 12,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProductInfo() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Descripción',
            style: AppTextStyles.subtitleMedium,
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            widget.product.description,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
              height: 1.5,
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
                _buildInfoRow('Peso', widget.product.weight),
                _buildInfoRow('Precio por unidad', widget.product.formattedPricePerUnit),
                _buildInfoRow('Disponibilidad', 'En stock'),
                if (widget.product.expirationDate != null)
                  _buildInfoRow('Fecha de vencimiento', widget.product.expirationDate!),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingXS),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        final isInCart = cart.isInCart(widget.product.id);
        final quantity = cart.getQuantity(widget.product.id);
        
        return Container(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          decoration: const BoxDecoration(
            color: AppColors.backgroundWhite,
            border: Border(
              top: BorderSide(color: AppColors.borderLight),
            ),
          ),
          child: Row(
            children: [
              // Selector de cantidad
              if (isInCart)
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.backgroundGrayLight,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: quantity > 1
                            ? () => cart.updateQuantity(widget.product.id, quantity - 1)
                            : () => cart.removeItem(widget.product.id),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: quantity > 1 ? AppColors.backgroundWhite : AppColors.errorRed,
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
                        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
                        child: Text(
                          '$quantity',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => cart.updateQuantity(widget.product.id, quantity + 1),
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
                  ),
                )
              else
                const SizedBox.shrink(),
              
              const SizedBox(width: AppDimensions.paddingL),
              
              // Botón principal
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (isInCart) {
                      Navigator.pushNamed(context, '/cart');
                    } else {
                      cart.addToCart(widget.product);
                    }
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
                    isInCart ? 'Ver carrito' : 'Agregar al carrito',
                    style: AppTextStyles.buttonLarge,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
