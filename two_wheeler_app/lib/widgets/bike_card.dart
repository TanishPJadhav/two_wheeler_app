import 'package:flutter/material.dart';
import '../data/bike_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BikeCard extends StatelessWidget {
  final Bike bike;
  final VoidCallback onTap;
  const BikeCard({super.key, required this.bike, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF1E1E1E)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(15)),
              child: Container(
                height: 110,
                width: double.infinity,
                color: bike.color.withValues(alpha: 0.08),
                child: CachedNetworkImage(
                  imageUrl: bike.image,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Center(
                    child: Icon(Icons.two_wheeler,
                        color: bike.color.withValues(alpha: 0.4), size: 36),
                  ),
                  errorWidget: (_, __, ___) => Center(
                    child: Icon(Icons.two_wheeler,
                        color: bike.color.withValues(alpha: 0.4), size: 36),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(bike.name,
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w700),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: bike.color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(bike.type,
                            style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                                color: bike.color)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text('🏷️ ${bike.brand}',
                      style: const TextStyle(
                          fontSize: 10, color: Color(0xFF666666))),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _stat('⚙️', bike.engine, 'Engine'),
                      const SizedBox(width: 4),
                      _stat('⛽', bike.mileage, 'Mileage'),
                      const SizedBox(width: 4),
                      _stat('💰', bike.price, 'Price'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: bike.color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        elevation: 0,
                      ),
                      child: const Text('Details →',
                          style: TextStyle(
                              fontSize: 11, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String emoji, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1C),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 10)),
            Text(value,
                style: const TextStyle(
                    fontSize: 8, fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center),
            Text(label,
                style: const TextStyle(
                    fontSize: 7, color: Color(0xFF555555))),
          ],
        ),
      ),
    );
  }
}
