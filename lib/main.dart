import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:iot_app/widgets/door_lock.dart';
import 'package:iot_app/widgets/energy_usage.dart';
import 'package:iot_app/widgets/fan.dart';
import 'package:iot_app/widgets/light.dart';
import 'package:iot_app/widgets/weather_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    final List<Widget> buttons = [
      DoorLock(height: screenHeight * 0.3),       // ~30% of screen height
      WeatherLoader(height: screenHeight * 0.26),
      Fan(height: screenHeight * 0.26),
      EnergyUsage(height: screenHeight * 0.23),
      Light(height: screenHeight * 0.28),
    ];
    return Scaffold(
      backgroundColor: Color(0xFF23272B),
      appBar: AppBar(
        backgroundColor: Color(0xFF23272B),
        centerTitle: true,

        title: Text(
          "IoT App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: MediaQuery.of(context).size.width * 0.06,
          ),
        ),
      ),
      body: MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        padding: const EdgeInsets.all(16),
        itemCount: buttons.length,
        itemBuilder: (context, index) {
          return buttons[index];
        },
      ),
    );
  }
}
