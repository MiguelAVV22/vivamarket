import '../models/product.dart';
import '../models/order.dart';
import '../models/address.dart';

class DataService {
  static final List<Product> _products = [
    // Lácteos
    Product(
      id: '1',
      name: 'Leche Entera PIL 1L',
      price: 13.50,
      image: 'assets/images/lacteos/leche.jpg',
      category: 'Lácteos',
      weight: '1 Litro',
      pricePerUnit: '13.50/L',
      description: 'Leche entera pasteurizada, rica en calcio y proteínas',
    ),
    Product(
      id: '2',
      name: 'Mantequilla 250g',
      price: 25.96,
      image: 'assets/images/lacteos/mantequilla.jpg',
      category: 'Lácteos',
      weight: '250g',
      pricePerUnit: '103.84/kg',
      description: 'Mantequilla fresca, perfecta para cocinar',
    ),
    Product(
      id: '3',
      name: 'Yogurt Natural 1L',
      price: 18.75,
      image: 'assets/images/lacteos/yogurt.jpg',
      category: 'Lácteos',
      weight: '1 Litro',
      pricePerUnit: '18.75/L',
      description: 'Yogurt natural sin azúcar',
    ),
    
    // Frutas y Verduras
    Product(
      id: '4',
      name: 'Bananas Frescas 1kg',
      price: 8.50,
      image: 'assets/images/frutasverduras/banana.jpg',
      category: 'Frutas',
      weight: '1kg',
      pricePerUnit: '8.50/kg',
      description: 'Ricas en potasio y fibra',
    ),
    Product(
      id: '5',
      name: 'Fresas Frescas 500g',
      price: 12.00,
      image: 'assets/images/frutasverduras/fresa.jpg',
      category: 'Frutas',
      weight: '500g',
      pricePerUnit: '24.00/kg',
      description: 'Fresas frescas, ricas en vitamina C',
    ),
    Product(
      id: '6',
      name: 'Manzanas Rojas 1kg',
      price: 6.75,
      image: 'assets/images/frutasverduras/manzana.jpg',
      category: 'Frutas',
      weight: '1kg',
      pricePerUnit: '6.75/kg',
      description: 'Manzanas frescas y crujientes',
    ),
    
    // Carnes
    Product(
      id: '7',
      name: 'Lomo de Res 500g',
      price: 35.50,
      image: 'assets/images/carnes/lomo.jpg',
      category: 'Carnes',
      weight: '500g',
      pricePerUnit: '71.00/kg',
      description: 'Corte premium, rica en proteínas',
    ),
    Product(
      id: '8',
      name: 'Pechuga de Pollo 1kg',
      price: 28.75,
      image: 'assets/images/carnes/pechuga de pollo.jpg',
      category: 'Carnes',
      weight: '1kg',
      pricePerUnit: '28.75/kg',
      description: 'Sin hueso, baja en grasa',
    ),
    Product(
      id: '9',
      name: 'Chuleta de Cerdo 750g',
      price: 32.90,
      image: 'assets/images/carnes/chuleta.jpg',
      category: 'Carnes',
      weight: '750g',
      pricePerUnit: '43.87/kg',
      description: 'Carne de cerdo fresca',
    ),
    Product(
      id: '10',
      name: 'Pescado Fresco 1kg',
      price: 45.00,
      image: 'assets/images/carnes/pescado.jpg',
      category: 'Carnes',
      weight: '1kg',
      pricePerUnit: '45.00/kg',
      description: 'Pescado fresco del día',
    ),
    
    // Snacks
    Product(
      id: '11',
      name: 'Cereal Integral 500g',
      price: 15.50,
      image: 'assets/images/snacks/cereal.jpg',
      category: 'Snacks',
      weight: '500g',
      pricePerUnit: '31.00/kg',
      description: 'Cereal integral rico en fibra',
    ),
    Product(
      id: '12',
      name: 'Galletas de Chocolate 200g',
      price: 8.75,
      image: 'assets/images/snacks/galleta.jpg',
      category: 'Snacks',
      weight: '200g',
      pricePerUnit: '43.75/kg',
      description: 'Galletas con chips de chocolate',
    ),
    Product(
      id: '13',
      name: 'Papas Fritas 150g',
      price: 6.25,
      image: 'assets/images/snacks/papas fritas.jpg',
      category: 'Snacks',
      weight: '150g',
      pricePerUnit: '41.67/kg',
      description: 'Papas fritas crujientes',
    ),
    
    // Limpieza
    Product(
      id: '14',
      name: 'Detergente 1L',
      price: 12.50,
      image: 'assets/images/limpieza/detergente.jpg',
      category: 'Limpieza',
      weight: '1 Litro',
      pricePerUnit: '12.50/L',
      description: 'Detergente para ropa',
    ),
    Product(
      id: '15',
      name: 'Suavizante 1L',
      price: 9.75,
      image: 'assets/images/limpieza/suavizante.jpg',
      category: 'Limpieza',
      weight: '1 Litro',
      pricePerUnit: '9.75/L',
      description: 'Suavizante para ropa',
    ),
    Product(
      id: '16',
      name: 'Escoba de Paja',
      price: 18.00,
      image: 'assets/images/limpieza/escoba.png',
      category: 'Limpieza',
      weight: '1 unidad',
      pricePerUnit: '18.00/unidad',
      description: 'Escoba tradicional de paja',
    ),
  ];
  
  static final List<Order> _orders = [
    Order(
      id: '1',
      products: [_products[0], _products[1], _products[3]],
      quantities: [2, 1, 1],
      total: 45.96,
      deliveryAddress: Address(
        id: '1',
        label: 'Casa',
        street: 'Av. Siempre Viva 742',
        city: 'La Paz',
        zone: 'Zona Norte',
        latitude: -16.5000,
        longitude: -68.1500,
        isDefault: true,
      ),
      orderDate: DateTime(2024, 1, 15),
      status: OrderStatus.delivered,
    ),
    Order(
      id: '2',
      products: [_products[6], _products[7], _products[4]],
      quantities: [1, 1, 2],
      total: 87.50,
      deliveryAddress: Address(
        id: '1',
        label: 'Casa',
        street: 'Av. Siempre Viva 742',
        city: 'La Paz',
        zone: 'Zona Norte',
        latitude: -16.5000,
        longitude: -68.1500,
        isDefault: true,
      ),
      orderDate: DateTime(2024, 1, 10),
      status: OrderStatus.delivered,
    ),
    Order(
      id: '3',
      products: [_products[8], _products[9], _products[10]],
      quantities: [1, 1, 1],
      total: 93.15,
      deliveryAddress: Address(
        id: '2',
        label: 'Trabajo',
        street: 'Calle Murillo 845',
        city: 'La Paz',
        zone: 'Zona Central',
        latitude: -16.5000,
        longitude: -68.1500,
        isDefault: false,
      ),
      orderDate: DateTime(2024, 1, 8),
      status: OrderStatus.delivered,
    ),
    Order(
      id: '4',
      products: [_products[11], _products[12], _products[13]],
      quantities: [2, 1, 1],
      total: 30.50,
      deliveryAddress: Address(
        id: '1',
        label: 'Casa',
        street: 'Av. Siempre Viva 742',
        city: 'La Paz',
        zone: 'Zona Norte',
        latitude: -16.5000,
        longitude: -68.1500,
        isDefault: true,
      ),
      orderDate: DateTime(2024, 1, 5),
      status: OrderStatus.delivered,
    ),
    Order(
      id: '5',
      products: [_products[14], _products[15], _products[0]],
      quantities: [1, 1, 3],
      total: 44.25,
      deliveryAddress: Address(
        id: '1',
        label: 'Casa',
        street: 'Av. Siempre Viva 742',
        city: 'La Paz',
        zone: 'Zona Norte',
        latitude: -16.5000,
        longitude: -68.1500,
        isDefault: true,
      ),
      orderDate: DateTime(2024, 1, 2),
      status: OrderStatus.delivered,
    ),
  ];
  
  static List<Product> getProducts() => _products;
  
  static List<Product> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }
  
  static List<Product> getProductsBySearch(String query) {
    return _products.where((product) => 
      product.name.toLowerCase().contains(query.toLowerCase()) ||
      product.category.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
  
  static List<Order> getOrders() => _orders;
  
  static List<String> getCategories() {
    return _products.map((product) => product.category).toSet().toList();
  }
  
  static Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}
