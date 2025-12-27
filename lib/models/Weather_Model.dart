class WeatherModel {
  final String cityName;
  final DateTime date;
  final String? image;
  final String temp;
  final String maxTemp;
  final String minTemp;
  final String weathercondition;
  WeatherModel({
    required this.cityName,
    required this.date,
    this.image,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.weathercondition,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['location']['name'],
      date: DateTime.parse(json['current']['last_updated']),
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      temp: json['current']['temp_c'].toStringAsFixed(0),
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c']
          .toStringAsFixed(0),
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c']
          .toStringAsFixed(0),
      weathercondition:
          json['forecast']['forecastday'][0]['day']['condition']['text'],
    );
  }
}
