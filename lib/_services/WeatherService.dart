import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:krishi_sathi/Models/Weather.dart';
import 'package:http/http.dart' as http;

class Weatherservice {
  static const BaseUrl = 'http://api.openweathermap.org/data/2.5/weather';
  final String apiKey;
  Weatherservice({required this.apiKey});

  Future<Weather> getWeather(String CityName) async {
    final response = await http.get(
      Uri.parse('$BaseUrl?q=$CityName&appid=$apiKey&units=metric'),
    );
    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('failed to load weather data');
    }
  }
    Future<String> getCurrentCity() async {
  LocationPermission permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }

  // If still denied, return empty string or handle error
  if (permission == LocationPermission.deniedForever ||
      permission == LocationPermission.denied) {
    return "";
  }

  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  List<Placemark> placemarks = await placemarkFromCoordinates(
    position.latitude,
    position.longitude,
  );

  String? city = placemarks[0].locality;
  return city ?? "";
}
    }