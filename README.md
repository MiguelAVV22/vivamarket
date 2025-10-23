# VivaMarket - Flutter Supermarket App

A complete Flutter application for a supermarket/grocery delivery service built according to comprehensive specifications.

## Features

### 🏠 Complete App Flow
- **Splash Screen** - 4-second animated logo display
- **Authentication** - Login/Signup with Google, Apple, and traditional forms
- **Phone Verification** - OTP verification system
- **Home Screen** - Product browsing with categories and search
- **Product Details** - Detailed product view with image gallery
- **Shopping Cart** - Full cart management with quantity controls
- **Checkout** - Payment and address selection with QR/Card options
- **Processing Payment** - Animated payment processing screen
- **Delivery Tracking** - Real-time delivery status with progress indicators
- **Categories** - Browse products by category
- **Offers** - Special deals and discounts
- **Favorites** - Save favorite products
- **Profile** - User profile and settings
- **Repeat Orders** - Reorder previous purchases

### 🛒 Shopping Features
- **Smart Cart** - Global cart state management
- **Discount System** - Automatic 3% discount on orders over Bs 100
- **Shipping Options** - Normal (Bs 7) and Express (Bs 15) delivery
- **Address Management** - Multiple saved addresses with map integration
- **Order History** - Repeat previous orders functionality

### 🎨 UI/UX Design
- **iPhone 14 Optimized** - 390x812px design
- **Color Scheme** - Green (#2E7D32) primary, Yellow (#F7FCD5) secondary
- **Modern UI** - Clean, intuitive interface with smooth animations
- **Responsive** - Adapts to different screen sizes
- **Accessibility** - Proper contrast and touch targets

## Technical Architecture

### 📱 State Management
- **Provider Pattern** - Global state management
- **CartProvider** - Shopping cart state
- **AuthProvider** - Authentication state
- **DeliveryProvider** - Delivery tracking state

### 🏗️ Project Structure
```
lib/
├── main.dart
├── models/           # Data models
├── providers/        # State management
├── screens/          # UI screens
│   ├── auth/         # Authentication screens
│   ├── home/         # Home and product screens
│   └── cart/         # Cart and checkout screens
├── widgets/          # Reusable components
├── constants/        # Colors, styles, dimensions
└── services/         # Data services
```

### 🛠️ Dependencies
- **Provider** - State management
- **Lucide Icons** - Modern icon set
- **Cached Network Image** - Image optimization
- **Google Maps** - Location services
- **Shared Preferences** - Local storage
- **Form Builder** - Form handling

## Getting Started

### Prerequisites
- Flutter SDK (3.9.2+)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd xmarketm
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### 🚀 Quick Start

1. **Launch the app** - Starts with splash screen
2. **Login/Register** - Use any phone number and password
3. **Browse products** - Navigate through categories
4. **Add to cart** - Tap the + button on products
5. **Checkout** - Complete your order with address and payment

## Features in Detail

### 🛍️ Shopping Experience
- **Product Categories** - 8 main categories with emoji icons
- **Product Search** - Search by name or category
- **Product Details** - Full product information with tabs
- **Cart Management** - Add, remove, update quantities
- **Smart Discounts** - Automatic discount calculation

### 📍 Location Services
- **Address Selection** - Choose from saved addresses
- **Map Integration** - Visual address selection
- **Delivery Tracking** - Real-time delivery status
- **Multiple Addresses** - Save home, work, etc.

### 💳 Payment System
- **Payment Methods** - QR code and card payment
- **Order Summary** - Detailed cost breakdown
- **Shipping Options** - Normal vs Express delivery
- **Discount Display** - Clear discount information

## Design Specifications

### 🎨 Color Palette
- **Primary Green**: #2E7D32
- **Secondary Yellow**: #F7FCD5
- **Text Colors**: #333333, #666666, #999999
- **Background**: #FFFFFF, #F5F5F5
- **Borders**: #E0E0E0, #F0F0F0

### 📐 Dimensions
- **Screen Size**: 390x812px (iPhone 14)
- **Padding**: 4px to 32px scale
- **Border Radius**: 4px to 24px
- **Icon Sizes**: 16px to 40px

### 🔤 Typography
- **Font Family**: Sans-serif
- **Base Size**: 16px
- **Headings**: 18px to 24px
- **Body Text**: 12px to 16px
- **Prices**: Bold, green color

## Sample Data

The app includes sample products across categories:

### 🥛 Lácteos
- Leche Entera PIL 1L - Bs 13.50
- Queso Mozzarella 500g - Bs 25.96
- Yogurt Natural 1L - Bs 18.75

### 🍎 Frutas y Verduras
- Bananas Frescas 1kg - Bs 8.50
- Tomates Rojos 500g - Bs 12.00
- Lechuga Criolla - Bs 6.75

### 🥩 Carnes
- Carne de Res 500g - Bs 35.50
- Pechuga de Pollo 1kg - Bs 28.75
- Chuleta de Cerdo 750g - Bs 32.90

## Development Notes

### 🔧 Customization
- **Colors**: Update `lib/constants/colors.dart`
- **Text Styles**: Modify `lib/constants/text_styles.dart`
- **Dimensions**: Adjust `lib/constants/dimensions.dart`
- **Products**: Edit `lib/services/data_service.dart`

### 📱 Platform Support
- **iOS**: Full support with native navigation
- **Android**: Material Design compliance
- **Web**: Responsive design (future)
- **Desktop**: Windows/macOS support (future)

### 🚀 Performance
- **Image Caching**: Optimized image loading
- **State Management**: Efficient provider pattern
- **Memory Usage**: Optimized widget tree
- **Smooth Animations**: 60fps animations

## Future Enhancements

### 🔮 Planned Features
- **Backend Integration** - Real API endpoints
- **Push Notifications** - Delivery updates
- **User Reviews** - Product ratings
- **Loyalty Program** - Points and rewards
- **Multi-language** - Spanish/English support
- **Dark Mode** - Theme switching

### 🛠️ Technical Improvements
- **Offline Support** - Cached data
- **Payment Gateway** - Real payment processing
- **Analytics** - User behavior tracking
- **Testing** - Unit and widget tests
- **CI/CD** - Automated deployment

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For questions or support, please contact the development team or create an issue in the repository.

---

**VivaMarket** - Your online supermarket, built with Flutter ❤️