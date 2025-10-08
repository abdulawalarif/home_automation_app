import 'package:flutter/material.dart';
 
class FanSpeedSlider extends StatefulWidget {
  final Function(double)? onChanged;
  const FanSpeedSlider({super.key, this.onChanged});

  @override
  State<FanSpeedSlider> createState() => _FanSpeedSliderState();
}

class _FanSpeedSliderState extends State<FanSpeedSlider> {
  double? fanSpeed;
  bool isLoading = true;
  bool hasError = false;

  Future<void> fetchFanSpeed() async {
    // Simulate 1-second delay and set dummy speed (e.g., 40)
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      fanSpeed = 40;
      isLoading = false;
      hasError = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchFanSpeed();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(color: Colors.white,),
      );
    }

    if (hasError || fanSpeed == null) {
      return Text(
        'Failed to load speed',
        style: TextStyle(color: Colors.red),
      );
    }

    return Slider(
      value: fanSpeed!,
      min: 0,
      max: 100,
      divisions: 100,
      label: fanSpeed!.toStringAsFixed(0),
      onChanged: (value) async {
        setState(() => fanSpeed = value);
        widget.onChanged?.call(value);
        int speedValue = value.toInt();
        debugPrint("Dummy speed update to: $speedValue");
        await Future.delayed(const Duration(seconds: 1));
      },
      activeColor: Colors.black,
      inactiveColor: Colors.white,
    );
  }
}