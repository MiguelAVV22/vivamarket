import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../services/data_service.dart';
import '../../widgets/header.dart';
import '../../widgets/product_card.dart';
import '../../widgets/delivery_card.dart';
import '../../widgets/cart_summary_bar.dart';
import '../../widgets/bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<String> _categories = [
    'Frutas', 'Verduras', 'Lácteos', 'Carnes',
    'Panadería', 'Bebidas', 'Snacks', 'Limpieza'
  ];
  final List<String> _categoryEmojis = [
    '🍎', '🥬', '🥛', '🥩',
    '🍞', '🥤', '🍿', '🧹'
  ];

  void _navigateToScreen(BuildContext context, int index) {
    switch (index) {
      case 0:
        // Home - ya estamos aquí
        break;
      case 1:
        Navigator.pushNamed(context, '/categories');
        break;
      case 2:
        Navigator.pushNamed(context, '/offers');
        break;
      case 3:
        Navigator.pushNamed(context, '/favorites');
        break;
      case 4:
        Navigator.pushNamed(context, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Stack(
        children: [
          Column(
            children: [
              // Header
              AppHeader(
                title: 'VivaMarket',
                subtitle: 'Tu supermercado en línea',
                onCartPressed: () => Navigator.pushNamed(context, '/cart'),
                onRepeatOrderPressed: () => Navigator.pushNamed(context, '/repeat-orders'),
                onProfilePressed: () => Navigator.pushNamed(context, '/profile'),
              ),
              
              // Contenido principal
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Tarjeta de delivery
                      const DeliveryCard(),
                      
                      // Banner promocional
                      _buildPromoBanner(),
                      
                      // Grid de categorías
                      _buildCategoryGrid(),
                      
                      // Secciones de productos
                      _buildProductSection('Lácteos', DataService.getProductsByCategory('Lácteos')),
                      _buildProductSection('Frutas', DataService.getProductsByCategory('Frutas')),
                      _buildProductSection('Carnes', DataService.getProductsByCategory('Carnes')),
                      
                      const SizedBox(height: AppDimensions.bottomNavHeight + AppDimensions.paddingXL),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          // Barra flotante del carrito
          const CartSummaryBar(),
          
          // Navegación inferior
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AppBottomNavigation(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() => _currentIndex = index);
                _navigateToScreen(context, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.all(AppDimensions.paddingL),
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.secondaryYellow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      ),
      child: Stack(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingM,
                      vertical: AppDimensions.paddingXS,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.promoBadgeBackground,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                    ),
                    child: Text(
                      'Oferta especial',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.promoBadgeText,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingS),
                  Text(
                    'Envío gratis',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'En compras mayores a Bs 200.00',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              ),
            ],
          ),
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.primaryGreen.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Categorías',
            style: AppTextStyles.titleSmall,
          ),
          const SizedBox(height: AppDimensions.paddingL),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: AppDimensions.paddingM,
              mainAxisSpacing: AppDimensions.paddingM,
              childAspectRatio: 1,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              return _buildCategoryItem(_categories[index], _categoryEmojis[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String name, String emoji) {
    return GestureDetector(
      onTap: () {
        // TODO: Navegar a categoría específica
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          border: Border.all(color: AppColors.borderGray),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: AppDimensions.paddingXS),
            Text(
              name,
              style: AppTextStyles.caption,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductSection(String title, List products) {
    if (products.isEmpty) return const SizedBox.shrink();
    
    return Container(
      margin: const EdgeInsets.only(top: AppDimensions.paddingXL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTextStyles.titleSmall,
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Ver todos los productos de la categoría
                  },
                  child: Text(
                    'Ver todo >',
                    style: AppTextStyles.linkMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.paddingL),
          SizedBox(
            height: AppDimensions.productCardHeight + AppDimensions.paddingL,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: products[index],
                  onTap: () => Navigator.pushNamed(
                    context,
                    '/product-detail',
                    arguments: products[index],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
