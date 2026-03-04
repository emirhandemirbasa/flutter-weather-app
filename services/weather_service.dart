import 'package:dio/dio.dart';
import '../models/weather_model.dart';

class WeatherService {
  final dio = Dio(
    BaseOptions(
      baseUrl: "https://api.openweathermap.org/data/2.5",
      queryParameters: {
        "units": "metric",
        "lang": "tr",
        "appid": "ab651cbd38347c63f9b5b8ea2ad0d5c8",
      },
    ),
  );

  Future<WeatherModel> getWeather(String city) async {
    final response = await dio.get("/weather", queryParameters: {"q": city});
    return WeatherModel.fromJson(response.data);
  }
}
