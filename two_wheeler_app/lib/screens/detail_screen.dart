import 'package:flutter/material.dart';
import '../data/bike_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailScreen extends StatelessWidget {
  final Bike bike;
  const DetailScreen({super.key, required this.bike});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: const Color(0xFF111111),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: bike.image,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: bike.color.withValues(alpha: 0.1),
                      child: Center(
                          child: Icon(Icons.two_wheeler,
                              color: bike.color, size: 60)),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: bike.color.withValues(alpha: 0.1),
                      child: Center(
                          child: Icon(Icons.two_wheeler,
                              color: bike.color, size: 60)),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFF0A0A0A).withValues(alpha: 0.9)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(bike.name,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w900)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: bike.color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: bike.color.withValues(alpha: 0.4)),
                        ),
                        child: Text(bike.type,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: bike.color)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('${bike.brand}  •  ${bike.fuelType}',
                      style: const TextStyle(
                          fontSize: 13, color: Color(0xFF666666))),
                  const SizedBox(height: 6),
                  Text(bike.price,
                      style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: bike.color)),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      _quickStat(Icons.speed, bike.topSpeed, 'Top Speed', bike.color),
                      const SizedBox(width: 12),
                      _quickStat(Icons.local_gas_station, bike.mileage, 'Mileage', bike.color),
                      const SizedBox(width: 12),
                      _quickStat(Icons.fitness_center, bike.weight, 'Weight', bike.color),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFF1E1E1E)),
                    ),
                    child: Column(
                      children: [
                        _specRow('🔧 Engine', bike.engine, true),
                        _specRow('⚡ Power', bike.power, false),
                        _specRow('🔩 Torque', bike.torque, true),
                        _specRow('⛽ Mileage', bike.mileage, false),
                        _specRow('🏎️ Top Speed', bike.topSpeed, true),
                        _specRow('⚖️ Weight', bike.weight, false),
                        _specRow('🛢️ Fuel Type', bike.fuelType, true),
                        _specRow('💰 Price', bike.price, false, isLast: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickStat(IconData icon, String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            Text(label,
                style: const TextStyle(
                    fontSize: 10, color: Color(0xFF666666))),
          ],
        ),
      ),
    );
  }

  Widget _specRow(String label, String value, bool shaded,
      {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
        color: shaded ? const Color(0xFF0F0F0F) : const Color(0xFF111111),
        borderRadius: isLast
            ? const BorderRadius.vertical(bottom: Radius.circular(15))
            : null,
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: Color(0xFF1A1A1A))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 13, color: Color(0xFF666666))),
          Text(value,
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
