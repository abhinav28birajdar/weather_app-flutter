import 'package:equatable/equatable.dart';

abstract class ForecastEvent extends Equatable {
  const ForecastEvent();

  @override
  List<Object?> get props => [];
}

class LoadForecast extends ForecastEvent {
  final double lat;
  final double lon;

  const LoadForecast({required this.lat, required this.lon});

  @override
  List<Object?> get props => [lat, lon];
}

class RefreshForecast extends ForecastEvent {
  const RefreshForecast();
}

class ToggleForecastView extends ForecastEvent {
  const ToggleForecastView();
}
