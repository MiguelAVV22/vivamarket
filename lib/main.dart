import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'constants/colors.dart';
import 'providers/cart_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/delivery_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/phone_verification_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/product/product_detail_screen.dart';
import 'screens/cart/cart_screen.dart';
import 'screens/checkout/checkout_screen.dart';
import 'screens/checkout/processing_payment_screen.dart';
import 'screens/checkout/add_address_screen.dart';
import 'screens/delivery/delivery_status_screen.dart';
import 'screens/categories/categories_screen.dart';
import 'screens/offers/offers_screen.dart';
import 'screens/favorites/favorites_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/orders/repeat_orders_screen.dart';
import 'models/product.dart';

void main() {
  runApp(const VivaMarketApp());
}

class VivaMarketApp extends StatelessWidget {
  const VivaMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => DeliveryProvider()),
      ],
      child: MaterialApp(
        title: 'VivaMarket',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          primaryColor: AppColors.primaryGreen,
          scaffoldBackgroundColor: AppColors.backgroundWhite,
          fontFamily: 'sans-serif',
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.backgroundWhite,
            elevation: 0,
            iconTheme: IconThemeData(color: AppColors.textPrimary),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryGreen,
              foregroundColor: AppColors.backgroundWhite,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/signup': (context) => const SignupScreen(),
          '/phone-verification': (context) => const PhoneVerificationScreen(),
          '/otp': (context) => const OTPScreen(),
          '/home': (context) => const HomeScreen(),
          '/cart': (context) => const CartScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/processing-payment': (context) => const ProcessingPaymentScreen(),
        '/delivery-status': (context) => const DeliveryStatusScreen(),
        '/add-address': (context) => const AddAddressScreen(),
          '/categories': (context) => const CategoriesScreen(),
          '/offers': (context) => const OffersScreen(),
          '/favorites': (context) => const FavoritesScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/repeat-orders': (context) => const RepeatOrdersScreen(),
          '/product-detail': (context) {
            final product = ModalRoute.of(context)!.settings.arguments as Product;
            return ProductDetailScreen(product: product);
          },
        },
      ),
    );
  }
}
