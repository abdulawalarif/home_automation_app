import 'package:flutter/material.dart';
import 'package:iot_app/widgets/text_for_app.dart';
import '../app_const.dart';
import 'button_for_action.dart';
import 'dart:math';

class Light extends StatefulWidget {
  final double height;

  const Light({super.key, required this.height});

  @override
  State<Light> createState() => _LightState();
}

class _LightState extends State<Light> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    final textSize24 = MediaQuery.of(context).size.width * 0.05;

    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = min(screenWidth * 0.23, 100).toDouble();
    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        color: Color(0xFF2C2F36),
        border: Border.all(color: Color(0xFF3C3E46)),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start, // align items to top
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextForApp(text: "Light", fontSize: textSize24),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Icon(
              isOn ? Icons.lightbulb : Icons.lightbulb_outline,
              size: iconSize,
              color: isOn ? Colors.amber : app_icons_color,
            ),
          ),
          BlackWhiteSwitch(
            initialState: isOn,
            onToggle: (bool newValue) async {
              print("Switch toggled: $newValue");
              await Future.delayed(const Duration(seconds: 1));
              setState(() {
                isOn = newValue;
              });
            },
          ),
        ],
      ),
    );
  }
}
