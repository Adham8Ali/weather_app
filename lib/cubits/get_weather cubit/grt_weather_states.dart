import 'package:weather_app/models/Weather_Model.dart';

class WeatherState {}

class NoweatherState extends WeatherState {}

class WeatherLoadedState extends WeatherState {
  final WeatherModel weatherModel;
  WeatherLoadedState(this.weatherModel);
}

class NoweatherFailureState extends WeatherState {
  final String errorMessage;
  NoweatherFailureState(this.errorMessage);
}
