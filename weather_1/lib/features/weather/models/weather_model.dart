class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final String icon; // optional, for weather icon

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.icon,
  });

  // Example from JSON (adjust according to your API)
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'],
      humidity: json['main']['humidity'],
      pressure: json['main']['pressure'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      icon: json['weather'][0]['icon'],
    );
  }
}