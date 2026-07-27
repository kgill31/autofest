import 'package:cloud_firestore/cloud_firestore.dart';

class VehicleModel {
  final String vehicleId;
  final String ownerId;

  final String brand;
  final String model;
  final String category;

  final int year;
  final int price;
  final int kilometers;

  final String fuel;
  final String transmission;

  final String state;
  final String city;

  final String description;

  final bool isSold;

  final List<String> imageUrls;

  final DateTime createdAt;

  const VehicleModel({
    required this.vehicleId,
    required this.ownerId,
    required this.brand,
    required this.model,
    required this.category,
    required this.year,
    required this.price,
    required this.kilometers,
    required this.fuel,
    required this.transmission,
    required this.state,
    required this.city,
    required this.description,
    this.isSold = false,
    required this.imageUrls,
    required this.createdAt,
  });

  factory VehicleModel.fromMap(
      Map<String, dynamic> map,
      String documentId,
      ) {
    return VehicleModel(
      vehicleId: documentId,
      ownerId: map['ownerId'] ?? '',
      brand: map['brand'] ?? '',
      model: map['model'] ?? '',
      category: map['category'] ?? '',
      year: map['year'] ?? 0,
      price: map['price'] ?? 0,
      kilometers: map['kilometers'] ?? 0,
      fuel: map['fuel'] ?? '',
      transmission: map['transmission'] ?? '',
      state: map['state'] ?? '',
      city: map['city'] ?? '',
      description: map['description'] ?? '',
      isSold: map['isSold'] ?? false,
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'ownerId': ownerId,
      'brand': brand,
      'model': model,
      'category': category,
      'year': year,
      'price': price,
      'kilometers': kilometers,
      'fuel': fuel,
      'transmission': transmission,
      'state': state,
      'city': city,
      'description': description,
      'isSold': isSold,
      'imageUrls': imageUrls,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

}