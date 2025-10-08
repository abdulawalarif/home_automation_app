
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../app_const.dart';
import 'button_for_action.dart';
import 'fan_speed_slider.dart';
import 'package:iot_app/widgets/text_for_app.dart';

class Fan extends StatefulWidget {
  final double height;

  const Fan({super.key, required this.height});

  @override
  State<Fan> createState() => _FanState();
}

class _FanState extends State<Fan> {
  late Future<bool> _fanStateFuture;

  Future<bool> fetchFanState() async {
    // Simulate a 1-second delay and return dummy state (e.g., OFF)
    await Future.delayed(const Duration(seconds: 1));
    return false;
  }

  @override
  void initState() {
    super.initState();
    _fanStateFuture = fetchFanState();
  }

  @override
  Widget build(BuildContext context) {
    final textSize24 = MediaQuery.of(context).size.width * 0.05;
    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = min(screenWidth * 0.2, 100).toDouble();

    return FutureBuilder<bool>(
      future: _fanStateFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // SHIMMER LOADING
          return shimmerPlaceholder(widget.height);
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error loading fan state',
              style: TextStyle(color: Colors.red),
            ),
          );
        } else {
          bool isFanOn = snapshot.data ?? false;

          return Container(
            height: widget.height,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2F36),
              border: Border.all(color: const Color(0xFF3C3E46)),
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.all(16),
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: SizedBox(
                    height: 25,
                    width: 25,
                    child: IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              backgroundColor: const Color(0xFF2C2F36),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              title: const Text(
                                "Adjust Fan Speed",
                                style: TextStyle(color: Colors.white),
                              ),
                              content: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.8,
                                height:
                                MediaQuery.of(context).size.height * 0.2,
                                child: FanSpeedSlider(
                                  onChanged: (speed) async {
                                    // Simulate a 1-second delay instead of network call
                                    await Future.delayed(const Duration(seconds: 1));
                                    debugPrint('Dummy speed change processed: $speed');
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                      icon: const Icon(Icons.more_vert),
                      iconSize: 18,
                      color: Colors.white,
                      padding: EdgeInsets.zero,
                      splashRadius: 14,
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextForApp(text: "Fan", fontSize: textSize24),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Icon(
                          Icons.wind_power,
                          size: iconSize,
                          color: app_icons_color,
                        ),
                      ),
                    ),
                    BlackWhiteSwitch(
                      initialState: isFanOn,
                      onToggle: (bool newValue) async {
                        final newState = newValue ? "ON" : "OFF";
                        // Simulate a 1-second delay instead of network call
                        await Future.delayed(const Duration(seconds: 1));
                        debugPrint("Dummy toggle processed. Fan turned $newState.");
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        }
      },
    );
  }

  Widget shimmerPlaceholder(double height) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFF2C2F36),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade800,
        highlightColor: Colors.grey.shade600,
        child: Column(
          children: [
            Container(
              height: 30,
              width: 100,
              color: Colors.white,
              margin: const EdgeInsets.all(10),
            ),
            Container(
              height: 60,
              width: 60,
              color: Colors.white,
              margin: const EdgeInsets.all(10),
            ),
            Container(
              height: 30,
              width: 50,
              color: Colors.white,
              margin: const EdgeInsets.all(10),
            ),
          ],
        ),
      ),
    );
  }
}
