import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/address.dart';

class DeliveryProvider extends ChangeNotifier {
  Order? _activeOrder;
  List<Address> _addresses = [];
  Address? _selectedAddress;
  bool _isExpressDelivery = false;
  
  Order? get activeOrder => _activeOrder;
  List<Address> get addresses => _addresses;
  Address? get selectedAddress => _selectedAddress;
  bool get isExpressDelivery => _isExpressDelivery;
  bool get hasActiveDelivery => _activeOrder != null;
  
  void initializeAddresses() {
    _addresses = [
      Address(
        id: '1',
        label: 'Casa',
        street: 'Av. Siempre Viva 742',
        city: 'La Paz',
        zone: 'Zona Norte',
        latitude: -16.5000,
        longitude: -68.1500,
        isDefault: true,
      ),
      Address(
        id: '2',
        label: 'Trabajo',
        street: 'Calle Murillo 845',
        city: 'La Paz',
        zone: 'Zona Central',
        latitude: -16.5000,
        longitude: -68.1500,
        isDefault: false,
      ),
    ];
    _selectedAddress = _addresses.firstWhere((addr) => addr.isDefault);
  }
  
  void setSelectedAddress(Address address) {
    _selectedAddress = address;
    notifyListeners();
  }
  
  void addAddress(Address address) {
    _addresses.add(address);
    notifyListeners();
  }
  
  void setExpressDelivery(bool isExpress) {
    _isExpressDelivery = isExpress;
    notifyListeners();
  }
  
  void startDelivery(Order order) {
    _activeOrder = order;
    notifyListeners();
  }
  
  void updateDeliveryStatus(OrderStatus status) {
    if (_activeOrder != null) {
      _activeOrder = _activeOrder!.copyWith(status: status);
      notifyListeners();
    }
  }
  
  void completeDelivery() {
    _activeOrder = null;
    notifyListeners();
  }
  
  double getShippingCost() {
    return _isExpressDelivery ? 15.0 : 7.0;
  }
}
