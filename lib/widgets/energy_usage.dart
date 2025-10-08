import 'package:flutter/material.dart';
import 'package:iot_app/widgets/text_for_app.dart';
import '../app_const.dart';
import 'dart:math';

class EnergyUsage extends StatelessWidget {
  final double height;
  const EnergyUsage({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    final textSize24 = MediaQuery.of(context).size.width * 0.05;
    final textSize34 = MediaQuery.of(context).size.width * 0.071;

    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = min(screenWidth * 0.17, 100).toDouble();
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Color(0xFF2C2F36),
        border: Border.all(color: Color(0xFF3C3E46)),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16), // added padding inside the container
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start, // align items to top
        crossAxisAlignment: CrossAxisAlignment.start, // align text to left
        children: [
          TextForApp(text: "Energy Usage", fontSize: textSize24),
          SizedBox(height: 10),
          Center(child: Icon(Icons.electric_bolt, size: iconSize, color: app_icons_color)),
          SizedBox(height: 10),
          TextForApp(text: "320 kWh", fontSize: textSize34),
        ],
      ),
    );
  }
}
