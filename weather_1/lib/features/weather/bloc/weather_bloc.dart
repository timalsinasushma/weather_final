import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_1/features/weather/repository/weather_repository.dart';
import 'weather_event.dart';
import 'weather_state.dart';
import '../models/weather_model.dart';


class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository repository;

  WeatherBloc(this.repository) : super(WeatherInitial()) {
    on<FetchWeather>(_onFetchWeather);
  }

  Future<void> _onFetchWeather(
      FetchWeather event, Emitter<WeatherState> emit) async {
    emit(WeatherLoading());
    try {
      final WeatherModel weather = await repository.getWeather(event.city);
      emit(WeatherLoaded(weather));
    } catch (e) {
      emit(WeatherError("Could not fetch weather"));
    }
  }
}