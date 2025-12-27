import 'package:dio/dio.dart';
import 'package:weather_app/models/Weather_Model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = 'af8fa55ee768458d922232705250310&q';
  WeatherService(this.dio);

  Future<WeatherModel> getcurrentWeather(
    String city, {
    required String cityName,
  }) async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast.json?key=$apiKey&q=$city&days=1',
      );
      WeatherModel weatherMosel = WeatherModel.fromJson(response.data);
      return weatherMosel;
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data['error']['message'] ??
          'oops something went wrong please try again later';
      throw Exception('Failed to load weather data: $errorMessage');
    }
  }
}
