import 'package:dio/dio.dart';
import 'package:env_flutter/env_flutter.dart';
import 'package:weather_app/models/weather.dart';


Future<Weather> getWeatherDate(String city) async {
  final Dio dio = Dio();
  final API_KEY = dotenv.env['API_KEY'];
  final response = await dio.get('https://api.openweathermap.org/data/2.5/weather?q=$city,ru&appid=$API_KEY');
  final data = response.data as Map<String, dynamic>;
  
  final weather = Weather(
  temp: data['main']['temp'].toInt() - 273,
  maxTemp: data['main']['temp_max'].toInt() - 273,
  minTemp: data['main']['temp_min'].toInt() - 273,
  icon: data['weather'][0]['icon']
  );

  return weather;
}