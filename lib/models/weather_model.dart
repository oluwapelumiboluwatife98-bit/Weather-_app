class Weather{
  final String cityName;
  final double temperature;
  final String mainCondition;
  Weather({
    required this.cityName,
    required this.mainCondition,
    required this.temperature});
    factory Weather.fromJson(Map<String,dynamic>json){
      return Weather(
        cityName: json['name'], 
        mainCondition: json['weather'][0]['main'], 
        temperature: json['main']['temp'].toDouble(),);
    }
    factory Weather.fromMap(Map data){
      return Weather(
        cityName: data['cityName'], 
        mainCondition: data['mainCondition'], 
        temperature: data['temperature'],);
    }
    Map<String,dynamic> toMap(){
      return{
        'cityName': cityName,
        'temperature': temperature,
        'mainCondition': mainCondition,
        };
    }
}