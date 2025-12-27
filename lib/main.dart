import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather%20cubit/grt_weather_states.dart';

import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false, // هنا في الـ MaterialApp الوحيد
            theme: ThemeData(
              primarySwatch: getThemeColor(
                context.read<GetWeatherCubit>().weatherModel?.weathercondition,
              ),
            ),
            home: const HomeView(),
          );
        },
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) return Colors.blueGrey;

  final String normalized = condition.trim().toLowerCase();

  switch (normalized) {
    case 'sunny':
    case 'clear':
      return Colors.orange;

    case 'partly cloudy':
      return Colors.blueGrey;

    case 'cloudy':
    case 'overcast':
      return Colors.grey;

    case 'mist':
    case 'fog':
    case 'freezing fog':
      return Colors.grey;

    case 'patchy rain possible':
    case 'patchy light drizzle':
    case 'light drizzle':
    case 'patchy light rain':
    case 'light rain':
    case 'light rain shower':
    case 'patchy light snow':
    case 'light snow':
    case 'light snow showers':
    case 'light sleet':
    case 'light sleet showers':
    case 'patchy freezing drizzle possible':
    case 'freezing drizzle':
    case 'light freezing rain':
      return Colors.lightBlue;

    case 'moderate rain at times':
    case 'moderate rain':
    case 'moderate or heavy rain shower':
      return Colors.blue;

    case 'heavy rain at times':
    case 'heavy rain':
    case 'torrential rain shower':
    case 'moderate or heavy freezing rain':
    case 'heavy freezing drizzle':
      return Colors.indigo;

    case 'thundery outbreaks possible':
    case 'patchy light rain with thunder':
    case 'moderate or heavy rain with thunder':
    case 'patchy light snow with thunder':
    case 'moderate or heavy snow with thunder':
      return Colors.deepPurple;

    case 'patchy snow possible':
    case 'patchy moderate snow':
    case 'moderate snow':
    case 'patchy heavy snow':
    case 'heavy snow':
    case 'blowing snow':
    case 'blizzard':
    case 'moderate or heavy snow showers':
    case 'moderate or heavy sleet':
    case 'moderate or heavy sleet showers':
    case 'ice pellets':
    case 'light showers of ice pellets':
    case 'moderate or heavy showers of ice pellets':
      return Colors.cyan;

    default:
      return Colors.blueGrey;
  }
}
