import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../app_const.dart';

class WeatherShimmerWidget extends StatelessWidget {
  final double height;

  const WeatherShimmerWidget({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF2C2F36),
        border: Border.all(color: const Color(0xFF3C3E46)),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade800,
        highlightColor: Colors.grey.shade700,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 28, width: 120, color: Colors.grey), // "Weather"
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(height: 70, width: 70, color: Colors.grey), // Icon
                Container(height: 45, width: 50, color: Colors.grey), // Temperature
              ],
            ),
            const SizedBox(height: 10),
            Container(height: 24, width: 100, color: Colors.grey), // Description
            const SizedBox(height: 5),
            Container(height: 24, width: 100, color: Colors.grey), // Date
          ],
        ),
      ),
    );
  }
}
