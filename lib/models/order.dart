import 'product.dart';
import 'address.dart';

enum OrderStatus {
  confirmed,
  preparing,
  onTheWay,
  delivered,
}

class Order {
  final String id;
  final List<Product> products;
  final List<int> quantities;
  final double total;
  final Address deliveryAddress;
  final DateTime orderDate;
  final OrderStatus status;
  final String? deliveryTime;
  final String? deliveryPersonName;
  final double? deliveryPersonRating;

  Order({
    required this.id,
    required this.products,
    required this.quantities,
    required this.total,
    required this.deliveryAddress,
    required this.orderDate,
    required this.status,
    this.deliveryTime,
    this.deliveryPersonName,
    this.deliveryPersonRating,
  });
  
  String get formattedTotal => 'Bs ${total.toStringAsFixed(2)}';
  
  String get statusText {
    switch (status) {
      case OrderStatus.confirmed:
        return 'Pedido confirmado';
      case OrderStatus.preparing:
        return 'Preparando';
      case OrderStatus.onTheWay:
        return 'En camino';
      case OrderStatus.delivered:
        return 'Entregado';
    }
  }
  
  String get formattedDate {
    final months = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    return '${orderDate.day} de ${months[orderDate.month - 1]}, ${orderDate.year}';
  }
  
  Order copyWith({
    String? id,
    List<Product>? products,
    List<int>? quantities,
    double? total,
    Address? deliveryAddress,
    DateTime? orderDate,
    OrderStatus? status,
    String? deliveryTime,
    String? deliveryPersonName,
    double? deliveryPersonRating,
  }) {
    return Order(
      id: id ?? this.id,
      products: products ?? this.products,
      quantities: quantities ?? this.quantities,
      total: total ?? this.total,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      orderDate: orderDate ?? this.orderDate,
      status: status ?? this.status,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      deliveryPersonName: deliveryPersonName ?? this.deliveryPersonName,
      deliveryPersonRating: deliveryPersonRating ?? this.deliveryPersonRating,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'products': products.map((p) => p.toJson()).toList(),
      'quantities': quantities,
      'total': total,
      'deliveryAddress': deliveryAddress.toJson(),
      'orderDate': orderDate.toIso8601String(),
      'status': status.name,
      'deliveryTime': deliveryTime,
      'deliveryPersonName': deliveryPersonName,
      'deliveryPersonRating': deliveryPersonRating,
    };
  }
  
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      products: (json['products'] as List<dynamic>?)
          ?.map((p) => Product.fromJson(p))
          .toList() ?? [],
      quantities: (json['quantities'] as List<dynamic>?)
          ?.map((q) => q as int)
          .toList() ?? [],
      total: (json['total'] ?? 0.0).toDouble(),
      deliveryAddress: Address.fromJson(json['deliveryAddress']),
      orderDate: DateTime.parse(json['orderDate']),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.confirmed,
      ),
      deliveryTime: json['deliveryTime'],
      deliveryPersonName: json['deliveryPersonName'],
      deliveryPersonRating: json['deliveryPersonRating']?.toDouble(),
    );
  }
}
