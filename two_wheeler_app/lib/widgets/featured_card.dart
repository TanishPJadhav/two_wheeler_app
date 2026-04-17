import 'package:flutter/material.dart';
import '../data/bike_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FeaturedCard extends StatelessWidget {
  final Bike bike;
  final VoidCallback onTap;
  const FeaturedCard({super.key, required this.bike, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: bike.color.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(15)),
              child: Container(
                height: 100,
                color: bike.color.withValues(alpha: 0.08),
                child: CachedNetworkImage(
                  imageUrl: bike.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  placeholder: (_, __) => Center(
                    child: Icon(Icons.two_wheeler,
                        color: bike.color.withValues(alpha: 0.4), size: 32),
                  ),
                  errorWidget: (_, __, ___) => Center(
                    child: Icon(Icons.two_wheeler,
                        color: bike.color.withValues(alpha: 0.4), size: 32),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bike.name,
                      style: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.w700),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Text(bike.price,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: bike.color)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
