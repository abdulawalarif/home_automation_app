import 'package:flutter/material.dart';

class BlackWhiteSwitch extends StatefulWidget {
  final bool initialState;
  final ValueChanged<bool> onToggle; // Callback that sends the new value

  const BlackWhiteSwitch({
    super.key,
    this.initialState = false,
    required this.onToggle,
  });

  @override
  State<BlackWhiteSwitch> createState() => _BlackWhiteSwitchState();
}

class _BlackWhiteSwitchState extends State<BlackWhiteSwitch> {
  late bool isOn;

  @override
  void initState() {
    super.initState();
    isOn = widget.initialState;
  }

  void _handleToggle() {
    setState(() {
      isOn = !isOn;
    });

    widget.onToggle(isOn);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Base sizes (based on 375 screen width)
    final double baseWidth = 50;
    final double baseHeight = 28;
    final double baseKnobSize = 30;

    // Scale factor
    final double scale = screenWidth / 375; // 375 is iPhone 11 width

    final double width = baseWidth * scale;
    final double height = baseHeight * scale;
    final double knobSize = baseKnobSize * scale;

    return GestureDetector(
      onTap: _handleToggle,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.black26,
          borderRadius: BorderRadius.circular(40),
        ),
        alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: knobSize,
          height: knobSize,
          decoration: BoxDecoration(
            color: Color(0xFFDCDDDF),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
