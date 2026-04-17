import 'package:flutter/material.dart';

class BrandTile extends StatelessWidget {
  final String brand;
  final Color color;
  final int count;
  final bool isActive;
  final VoidCallback onTap;

  const BrandTile({
    super.key,
    required this.brand,
    required this.color,
    required this.count,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? color.withValues(alpha: 0.15) : const Color(0xFF161616),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: isActive ? color : const Color(0xFF222222), width: 1.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Text(brand[0],
                  style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w800,
                      fontSize: 14)),
            ),
            const SizedBox(height: 5),
            Text(brand,
                style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70)),
            Text('$count bike${count != 1 ? "s" : ""}',
                style: const TextStyle(
                    fontSize: 9, color: Color(0xFF555555))),
          ],
        ),
      ),
    );
  }
}
