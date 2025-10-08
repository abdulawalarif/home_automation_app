// Fake weather service with 1s delay and static shape matching consumer expectations

Future<Map<String, dynamic>> fetchWeatherWithoutApiKey(double lat, double lon) async {
  await Future.delayed(const Duration(seconds: 1));
  // Must include keys used by WeatherLoader: current_weather.weathercode & temperature
  return {
    'current_weather': {
      'weathercode': 1, // e.g., 1 = Mainly clear in mapping
      'temperature': 24.0,
    }
  };
}

