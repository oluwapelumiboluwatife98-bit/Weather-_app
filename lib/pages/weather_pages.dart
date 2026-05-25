import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:just_peactice/models/weather_model.dart';
import 'package:just_peactice/services/weather_service.dart';
import 'package:lottie/lottie.dart';
class WeatherPages extends StatefulWidget {
  const WeatherPages({super.key});

  @override
  State<WeatherPages> createState() => _WeatherPagesState();
}

class _WeatherPagesState extends State<WeatherPages> {
  final _weatherService = WeatherService('be67dffb8150ebd92671151f86825a15');
  Weather? _weather;
  final weatherBox = Hive.box('weatherBox');
  bool isOffline = false;
  _fetchWeather() async{
    String cityName = await _weatherService.getCurrentCity();
    try{
      final weather = await _weatherService.getWeather(cityName);
      await weatherBox.put('lastweather',
      weather.toMap(),);
      setState(() {
        _weather = weather;
        isOffline = false;
      });
    }
    catch (e) {
      final cachedData = 
      weatherBox.get('lastweather');
      if (cachedData != null){
        setState(() {
          _weather = Weather.fromMap(cachedData);
          isOffline = true;
        });
      }
    }
  }
  String getWeatherAnimation(String? maincondition){
    if (maincondition == null) return 'assets/sunny.json';
    switch (maincondition.toLowerCase()){
      case 'clear':
       return 'assets/sunny.json';
      case 'rain':
      case 'drizzle':
      case 'shower rain':
       return 'assets/rainy.json';
      case 'thunderstorm':
      case 'smoke':
      case 'squall':
      case 'tornado':
       return 'assets/thunder.json';
      case 'clouds':
      case 'mist':
      case 'fog':
      case 'haze':
      case 'dust':
      case 'sand':
      case 'ash':
       return 'assets/storm.json';
      default:
      return 'assets/sunny.json';

    }
  }
  @override
  void initState(){
    super.initState();
    _fetchWeather();
  }
   @override
  Widget build(BuildContext context) {
    if (_weather == null) {return Scaffold(body: Center(
      child: CircularProgressIndicator(),
    ),
    );}
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20,),
               Icon(Icons.location_on,
            color: Colors.black,),
            SizedBox(height: 10),
            Text(_weather?.cityName??"loading city....",
            style: TextStyle(
              fontSize: 20,
              color: Colors.black
            ),
            ),
            Text(isOffline?"offline (cached)":"Online",),
            Expanded(
              child: Center(
                child: Lottie.asset(getWeatherAnimation(_weather?.mainCondition),
                height: 250,
                width: 250,),
              ),
            ),
                Text('${_weather?.temperature.round()}°C',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
            ),
            Text(_weather?.mainCondition?? ""),
            SizedBox(height: 30,),
            ],
          
        ),
      ),    
    );
  }
}