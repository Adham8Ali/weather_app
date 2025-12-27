import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather%20cubit/grt_weather_states.dart';
import 'package:weather_app/models/Weather_Model.dart';
import 'package:weather_app/service/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(NoweatherState());
  WeatherModel? weatherModel;
  getWeather({required String cityName}) async {
    try {
      WeatherModel weatherModel = await WeatherService(
        Dio(),
      ).getcurrentWeather(cityName, cityName: cityName);

      emit(WeatherLoadedState(weatherModel));
    } catch (e) {
      emit(NoweatherFailureState(e.toString()));
    }
  }
}
