import 'dart:typed_data';

class PropertyModel {
  String id;

  String title;
  String address;
  String description;

  List<Uint8List> images;

  String category;

  double rentPrice;

  int bedrooms;
  int bathrooms;

  String ownerName;
  String ownerPhone;

  String propertyType;

  String city;
  String area;

  String houseSize;
  String floorNumber;

  bool parkingAvailable;

  String status;

  DateTime createdTime;
  DateTime updatedTime;

  bool isAvailable;
  bool isFavorite;

  PropertyModel({
    required this.id,
    required this.title,
    required this.address,
    required this.description,
    required this.images,
    required this.category,
    required this.rentPrice,
    required this.bedrooms,
    required this.bathrooms,
    required this.ownerName,
    required this.ownerPhone,
    required this.propertyType,
    required this.city,
    required this.area,
    required this.houseSize,
    required this.floorNumber,
    required this.parkingAvailable,
    required this.status,
    required this.createdTime,
    required this.updatedTime,
    this.isAvailable = true,
    this.isFavorite = false,
  });
}