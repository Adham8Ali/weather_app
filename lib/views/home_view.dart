import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather%20cubit/grt_weather_states.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/views/searh_view.dart';
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        Color appBarColor = Colors.blueGrey;
        if (state is WeatherLoadedState) {
          appBarColor = getThemeColor(state.weatherModel.weathercondition);
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: appBarColor,
            title: const Text('Weather App'),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SearchView()),
                  );
                },
                icon: const Icon(Icons.search),
              ),
            ],
          ),
          body: BlocBuilder<GetWeatherCubit, WeatherState>(
            builder: (context, state) {
              if (state is NoweatherState) {
                return const NoWeatherBody();
              } else if (state is WeatherLoadedState) {
                return WeatherInfoBody(weather: state.weatherModel);
              } else if (state is NoweatherFailureState) {
                return const Center(
                  child: Text(
                    'Oops! There was an error loading weather.',
                    style: TextStyle(fontSize: 18, color: Colors.red),
                  ),
                );
              }
              return const Center(
                child: Text('Search for a city to get weather'),
              );
            },
          ),
        );
      },
    );
  }
}
