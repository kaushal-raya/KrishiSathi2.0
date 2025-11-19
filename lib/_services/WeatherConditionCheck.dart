import 'package:flutter/material.dart';
import 'package:krishi_sathi/Models/Weather.dart';
import 'package:lottie/lottie.dart';

class WeatherConditionCheck extends StatefulWidget {
  
  const WeatherConditionCheck({super.key});

  @override
  State<WeatherConditionCheck> createState() => _WeatherConditionCheckState();

  /// Returns the path to the correct animation based on weather condition
   static  weatherCheckCondition(String? mainCondition) {
    if (mainCondition == null || mainCondition.isEmpty) {
      return 'assets/Animations/normal.jpg'; // default when loading or null
    }
    switch (mainCondition.toLowerCase()) {
      // ☀️ Sunny / Clear / Sand
      case 'clear':
      case 'sand':
        return 'assets/Animations/sun.jpg';

      // ☁️ Clouds / Overcast
      case 'clouds':
      case 'overcast':
        return 'assets/Animations/cloud.jpg';

      // 🌧 Rain / Drizzle
      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return 'assets/Animations/rain.jpg';

      // ⚡ Thunderstorm
      case 'thunderstorm':
      case 'storm':
        return 'assets/Animations/thunder.jpg';

      // ❄️ Snow
      case 'snow':
      case 'sleet':
        return 'assets/Animations/thunder.jpg';

      // 🌫 Mist / Fog / Haze / Smoke
      case 'mist':
      case 'fog':
      case 'haze':
      case 'smoke':
        return 'assets/Animations/haze.jpg';

      // 🌪 Windy / Tornado / Squall
      case 'tornado':
      case 'squall':
      case 'wind':
        return 'assets/Animations/rain.jpg';

      // 🌅 Default
      default:
        return 'assets/Animations/normal.jpg';
    }
  }
}

class _WeatherConditionCheckState extends State<WeatherConditionCheck> {
 
Weather? _weather;
  @override
  Widget build(BuildContext context) {
    // Safely get animation path
    final animationPath = WeatherConditionCheck.weatherCheckCondition(_weather?.Maincondition);

    return Image.asset(animationPath);
  }
}
