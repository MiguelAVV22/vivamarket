class Product {
  final String id;
  final String name;
  final double price;
  final String image;
  final String category;
  final String weight;
  final String pricePerUnit;
  final String description;
  final bool isAvailable;
  final String? expirationDate;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    required this.weight,
    required this.pricePerUnit,
    required this.description,
    this.isAvailable = true,
    this.expirationDate,
  });
  
  String get formattedPrice => 'Bs ${price.toStringAsFixed(2)}';
  
  String get formattedPricePerUnit => 'Bs $pricePerUnit';
  
  Product copyWith({
    String? id,
    String? name,
    double? price,
    String? image,
    String? category,
    String? weight,
    String? pricePerUnit,
    String? description,
    bool? isAvailable,
    String? expirationDate,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      category: category ?? this.category,
      weight: weight ?? this.weight,
      pricePerUnit: pricePerUnit ?? this.pricePerUnit,
      description: description ?? this.description,
      isAvailable: isAvailable ?? this.isAvailable,
      expirationDate: expirationDate ?? this.expirationDate,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'category': category,
      'weight': weight,
      'pricePerUnit': pricePerUnit,
      'description': description,
      'isAvailable': isAvailable,
      'expirationDate': expirationDate,
    };
  }
  
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      weight: json['weight'] ?? '',
      pricePerUnit: json['pricePerUnit'] ?? '',
      description: json['description'] ?? '',
      isAvailable: json['isAvailable'] ?? true,
      expirationDate: json['expirationDate'],
    );
  }
}
