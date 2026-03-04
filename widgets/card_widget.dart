import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel data;

  const WeatherCard({required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Card(
        color: Colors.blue.shade300,
        child: DefaultTextStyle(
          style: const TextStyle(color: Colors.white),
          child: Column(
            children: [
              Text(
                data.name ?? "",
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "${data.main?.temp}°",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(data.weather?[0].description ?? ""),
              Image.network(
                "https://openweathermap.org/img/wn/${data.weather![0].icon}@2x.png",
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      const Icon(Icons.water),
                      Text("${data.main?.humidity}"),
                    ],
                  ),
                  const SizedBox(width: 40),
                  Column(
                    children: [
                      const Icon(Icons.wind_power_outlined),
                      Text("${data.wind?.speed}"),
                    ],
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
