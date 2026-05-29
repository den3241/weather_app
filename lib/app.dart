import 'package:flutter/material.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/theme.dart';
import 'package:weather_app/utils/getWeatherDate.dart';


class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {

  Weather? weather;
  final TextEditingController controller = TextEditingController();

  void getData() async {
    String city = controller.text;
    if (city == '') {
      city = 'Челябинск';
    }
    final data = await getWeatherDate(city);
    weather = data;
    setState(() {});
  }

  @override
  void initState(){
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme,
      home: Scaffold(
        body: weather == null ?
        Center(child: CircularProgressIndicator()) :
        Padding(
          padding: EdgeInsets.all(18),
          child: ListView(
            children: [
              TextField(
                onSubmitted: (value) => getData(),
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'Введите город',
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.lightBlue)
                  )
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Column(
                  children: [
                    Image.network('https://openweathermap.org/img/wn/${weather?.icon}@4x.png', width: 180, height: 180),
                    SizedBox(height: 20),
                    Text('${weather?.temp}°C', style: TextStyle(fontSize: 60, color:Colors.white)),
                    Text('${weather?.maxTemp}°C / ${weather?.minTemp}°C', style: TextStyle(fontSize: 20, color:Colors.white))
                  ],
                ),
              )
            ],
          ),
          )
      ),
    );
  }
}