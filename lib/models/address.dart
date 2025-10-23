class Address {
  final String id;
  final String label;
  final String street;
  final String city;
  final String zone;
  final double latitude;
  final double longitude;
  final bool isDefault;

  Address({
    required this.id,
    required this.label,
    required this.street,
    required this.city,
    required this.zone,
    required this.latitude,
    required this.longitude,
    this.isDefault = false,
  });
  
  String get fullAddress => '$street, $zone, $city';
  
  Address copyWith({
    String? id,
    String? label,
    String? street,
    String? city,
    String? zone,
    double? latitude,
    double? longitude,
    bool? isDefault,
  }) {
    return Address(
      id: id ?? this.id,
      label: label ?? this.label,
      street: street ?? this.street,
      city: city ?? this.city,
      zone: zone ?? this.zone,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDefault: isDefault ?? this.isDefault,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'street': street,
      'city': city,
      'zone': zone,
      'latitude': latitude,
      'longitude': longitude,
      'isDefault': isDefault,
    };
  }
  
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'] ?? '',
      label: json['label'] ?? '',
      street: json['street'] ?? '',
      city: json['city'] ?? '',
      zone: json['zone'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      isDefault: json['isDefault'] ?? false,
    );
  }
}
