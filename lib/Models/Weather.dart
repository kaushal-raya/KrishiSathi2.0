class Weather {
  final String cityname;
  final double temperature;
  final String Maincondition;

  Weather({
    required this.Maincondition,
    required this.cityname,
    required this.temperature,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      Maincondition: json['weather'][0]['main'] ?? '',
      cityname: json['name'] ?? '',
      temperature: (json['main']['temp'] as num).toDouble(),
    );
  }
}
