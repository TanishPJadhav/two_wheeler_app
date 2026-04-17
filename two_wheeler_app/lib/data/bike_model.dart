import 'package:flutter/material.dart';

class Bike {
  final int id;
  final String name;
  final String type;
  final String brand;
  final String engine;
  final String mileage;
  final String power;
  final String torque;
  final String weight;
  final String topSpeed;
  final String price;
  final String fuelType;
  final Color color;
  final String image;

  const Bike({
    required this.id,
    required this.name,
    required this.type,
    required this.brand,
    required this.engine,
    required this.mileage,
    required this.power,
    required this.torque,
    required this.weight,
    required this.topSpeed,
    required this.price,
    required this.fuelType,
    required this.color,
    required this.image,
  });
}
