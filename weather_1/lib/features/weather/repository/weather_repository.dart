import '../models/weather_model.dart';

class WeatherRepository {
  Future<WeatherModel> getWeather(String city) async {
    await Future.delayed(const Duration(seconds: 1)); // simulate API delay

    // Return sample data with humidity, pressure, windSpeed, and icon
    return WeatherModel(
      cityName: city,
      temperature: 25.0,       // in Celsius
      description: "Sunny",
      humidity: 60,             // in %
      pressure: 1012,           // in hPa
      windSpeed: 5.0,           // in m/s
      icon: "01d",              // OpenWeatherMap sunny icon code
    );
  }
}