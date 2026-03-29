import 'package:equatable/equatable.dart';
import '../../../domain/entities/forecast_entity.dart';

abstract class ForecastState extends Equatable {
  const ForecastState();

  @override
  List<Object?> get props => [];
}

class ForecastInitial extends ForecastState {
  const ForecastInitial();
}

class ForecastLoading extends ForecastState {
  const ForecastLoading();
}

class ForecastLoaded extends ForecastState {
  final ForecastResponseEntity forecast;
  final bool isChartView;
  final bool isFromCache;

  const ForecastLoaded({
    required this.forecast,
    this.isChartView = false,
    this.isFromCache = false,
  });

  ForecastLoaded copyWith({
    ForecastResponseEntity? forecast,
    bool? isChartView,
    bool? isFromCache,
  }) {
    return ForecastLoaded(
      forecast: forecast ?? this.forecast,
      isChartView: isChartView ?? this.isChartView,
      isFromCache: isFromCache ?? this.isFromCache,
    );
  }

  @override
  List<Object?> get props => [forecast, isChartView, isFromCache];
}

class ForecastError extends ForecastState {
  final String message;

  const ForecastError({required this.message});

  @override
  List<Object?> get props => [message];
}
