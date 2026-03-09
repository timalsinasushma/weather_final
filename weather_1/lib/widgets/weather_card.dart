import 'package:flutter/material.dart';
import '../features/weather/models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              weather.cityName,
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  "http://openweathermap.org/img/wn/${weather.icon}@2x.png",
                  width: 50,
                  height: 50,
                ),
                const SizedBox(width: 10),
                Text(
                  "${weather.temperature.toStringAsFixed(1)}°C",
                  style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              weather.description,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Icon(Icons.opacity, color: Colors.white),
                    const SizedBox(height: 4),
                    Text("${weather.humidity}%", style: const TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.speed, color: Colors.white),
                    const SizedBox(height: 4),
                    Text("${weather.pressure} hPa", style: const TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.air, color: Colors.white),
                    const SizedBox(height: 4),
                    Text("${weather.windSpeed} m/s", style: const TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}