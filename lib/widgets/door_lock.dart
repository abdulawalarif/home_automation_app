import 'package:flutter/material.dart';
import 'package:iot_app/widgets/text_for_app.dart';
import 'button_for_action.dart';
// Remove network usage; simulate with delay
import 'dart:math';

class DoorLock extends StatefulWidget {
  final double height;

  const DoorLock({super.key, required this.height});

  @override
  State<DoorLock> createState() => _DoorLockState();
}

class _DoorLockState extends State<DoorLock> {
  @override
  Widget build(BuildContext context) {
    final textSize24 = MediaQuery.of(context).size.width * 0.05;
    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = min(screenWidth * 0.27, 100).toDouble();
    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        color: Color(0xFF2C2F36),
        border: Border.all(color: Color(0xFF3C3E46)),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start, // align items to top
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextForApp(text: "Door Lock", fontSize: textSize24),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Icon(Icons.lock, size: iconSize, color: Color(0xFF575C62)),
            ),
          ),

          Row(
            children: [
              TextForApp(text: 'Locked', fontSize: textSize24),
              SizedBox(width: 10),
              BlackWhiteSwitch(
                initialState: false,
                onToggle: (bool newValue) async {
                  print("Switch toggled: $newValue");
                  await Future.delayed(const Duration(seconds: 1));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
