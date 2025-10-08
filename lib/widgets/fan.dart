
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

class _FanState extends State<Fan> with SingleTickerProviderStateMixin {
  late Future<bool> _fanStateFuture;
  late AnimationController _rotationController;
  bool _isFanOn = false;

  Future<bool> fetchFanState() async {
    // Simulate a 1-second delay and return dummy state (e.g., OFF)
    await Future.delayed(const Duration(seconds: 1));
    return false;
  }

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fanStateFuture = fetchFanState().then((value) {
      _isFanOn = value;
      if (_isFanOn) {
        _rotationController.repeat();
      } else {
        _rotationController.stop();
      }
      return value;
    });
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
          bool isFanOn = _isFanOn;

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
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.wind_power,
                              size: iconSize,
                              color: app_icons_color,
                            ),
                            if (_isFanOn)
                              RotationTransition(
                                turns: CurvedAnimation(
                                  parent: _rotationController,
                                  curve: Curves.linear,
                                ),
                                child: ClipPath(
                                  clipper: _FanBladesClipper(),
                                  child: Icon(
                                    Icons.wind_power,
                                    size: iconSize,
                                    color: app_icons_color,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    BlackWhiteSwitch(
                      initialState: isFanOn,
                      onToggle: (bool newValue) async {
                        final newState = newValue ? "ON" : "OFF";
                        // Simulate a 1-second delay instead of network call
                        await Future.delayed(const Duration(seconds: 1));
                        setState(() {
                          _isFanOn = newValue;
                        });
                        if (newValue) {
                          _rotationController.repeat();
                        } else {
                          _rotationController.stop();
                        }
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

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }
}

class _FanBladesClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    final double radius = size.width / 2;
    final Offset center = Offset(size.width / 2, size.height / 2);

    // Create 3 blade-like pie slices spaced evenly
    for (int i = 0; i < 3; i++) {
      final double startAngle = (i * 120) * 3.1415926535 / 180.0;
      final double endAngle = startAngle + (60 * 3.1415926535 / 180.0);

      final Path blade = Path();
      blade.moveTo(center.dx, center.dy);
      blade.arcTo(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        endAngle - startAngle,
        false,
      );
      blade.close();
      path.addPath(blade, Offset.zero);
    }

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
