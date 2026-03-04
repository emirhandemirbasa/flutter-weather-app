import 'package:flutter/material.dart';
import 'package:flutter_gridview/widgets/card_widget.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final sehirler = [
    "Bursa",
    "İstanbul",
    "Ankara",
    "Van",
    "Kütahya",
    "Sinop",
    "Berlin",
    "Tokyo",
    "Burdur",
    "Kocaeli",
  ];

  Future<WeatherModel>? weatherFuture;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text(
          "Hava Durumu Uygulaması",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          FutureBuilder(
            future: weatherFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }
              if (snapshot.hasData) {
                return WeatherCard(data: snapshot.data!);
              }
              if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              }
              return const SizedBox();
            },
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: sehirler.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  setState(() {
                    weatherFuture = WeatherService().getWeather(
                      sehirler[index],
                    );
                  });
                },
                child: Card(child: Center(child: Text(sehirler[index]))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
