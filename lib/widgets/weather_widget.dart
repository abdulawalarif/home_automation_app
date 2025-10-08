import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:iot_app/widgets/text_for_app.dart';
import 'package:iot_app/widgets/wheather_shimmer.dart';
import '../app_const.dart';
import '../services/location_tracking.dart';
import '../services/weather_condition.dart';

class WeatherWidget extends StatelessWidget {
  final double height;
  final int temperature;
  final String description;

  const WeatherWidget({
    super.key,
    required this.height,
    required this.temperature,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final textSize24 = MediaQuery.of(context).size.width * 0.05;
    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = min(screenWidth * 0.17, 100).toDouble();
    final now = DateTime.now();
    final formattedDate = DateFormat('E, HH:mm').format(now);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Color(0xFF2C2F36),
        border: Border.all(color: Color(0xFF3C3E46)),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextForApp(text: "Weather", fontSize: textSize24),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(
                Icons.cloud,
                size: iconSize,
                color: app_icons_color,
              ),
              TextForApp(
                text: "$temperature°",
                fontSize: MediaQuery.of(context).size.width * 0.1,
              ),
            ],
          ),
          SizedBox(height: 10),
          TextForApp(text: description, fontSize: textSize24),
          SizedBox(height: 5),
          TextForApp(text: formattedDate, fontSize: textSize24),
        ],
      ),
    );
  }
}

class WeatherLoader extends StatefulWidget {
  final double height;

  const WeatherLoader({super.key, required this.height});

  @override
  State<WeatherLoader> createState() => _WeatherLoaderState();
}

class _WeatherLoaderState extends State<WeatherLoader> {
  double? temperature;
  String? description;
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    loadWeather();
  }

  Future<void> loadWeather() async {
    try {
      final position = await getCurrentPosition();
      final weather = await fetchWeatherWithoutApiKey(
        position.latitude,
        position.longitude,
      );

      final weatherCode = weather['current_weather']['weathercode'];
      final temp = weather['current_weather']['temperature'];

      setState(() {
        temperature = temp.toDouble();
        description = weatherCodeMap[weatherCode] ?? "Unknown";
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return WeatherShimmerWidget(height: widget.height);
    } else if (error.isNotEmpty) {
      return TextForApp(text: "Error: $error", fontSize: 18);
    } else {
      return WeatherWidget(
        height: widget.height,
        temperature: temperature?.toInt() ?? 0,
        description: description!,
      );
    }
  }
}
