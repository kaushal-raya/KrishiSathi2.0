import 'package:flutter/material.dart';
import 'package:krishi_sathi/Models/Weather.dart';
import 'package:krishi_sathi/_services/WeatherConditionCheck.dart';
import 'package:krishi_sathi/_services/WeatherService.dart';

class Weatherscreen extends StatefulWidget {
  const Weatherscreen({super.key});
  @override
  State<Weatherscreen> createState() => _WeatherscreenState();
}

class _WeatherscreenState extends State<Weatherscreen> {
  final Weatherservice _weatherservice = Weatherservice(
    apiKey: '96cc3030f4115bf1cc75cb1794c22690',
  );
  Weather? _weather;

  // --- Logic remains the same ---
  _fetchWeather() async {
    String cityname = await _weatherservice.getCurrentCity();

    try {
      final weather = await _weatherservice.getWeather(cityname);
      setState(() {
        _weather = weather;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }
  // --------------------------------

  @override
  Widget build(BuildContext context) {
    const String unit = "°C";

    if (_weather == null) {
      return AspectRatio(
        aspectRatio: 1.8,
        child: Center(child: CircularProgressIndicator(color: Colors.green)),
      );
    }

    final String weatherCondition =
        _weather?.Maincondition ?? "Clear"; // Default for safety
    final String cityName = _weather?.cityname ?? "Loading...";
    final String temperature =
        _weather?.temperature?.round().toString() ?? "--";

    return AspectRatio(
      aspectRatio: 1.8,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        decoration: BoxDecoration(
          // Use a default color while loading or if image asset fails
          color: Colors.grey[800],
          image: DecorationImage(
            image: AssetImage(
              // Assuming this method returns a valid path string
              WeatherConditionCheck.weatherCheckCondition(weatherCondition),
            ),
            fit: BoxFit.cover,
            // Darken the image and add a subtle vertical gradient for better text visibility
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.32),
              BlendMode.darken,
            ),
          ),
          borderRadius: BorderRadius.circular(20),
          // Subtle shadow to lift the card
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              spreadRadius: 5,
              blurRadius: 7,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            // Optional: A subtle gradient overlay for more depth
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black.withOpacity(0.4), Colors.transparent],
            ),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // --- TOP Section: Location and Weather Condition ---
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      // City Name
                      Flexible(
                        child: Text(
                          cityName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    weatherCondition,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.normal,
                      fontSize: 18,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),

              // --- BOTTOM Section: Temperature ---
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Temperature
                  Text(
                    "$temperature$unit",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 55, // Large font for temperature
                      fontWeight: FontWeight.w900,
                      height: 1, // Minimize extra spacing
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Current Weather Status",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
