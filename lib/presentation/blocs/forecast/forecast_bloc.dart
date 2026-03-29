import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_forecast.dart';
import 'forecast_event.dart';
import 'forecast_state.dart';

class ForecastBloc extends Bloc<ForecastEvent, ForecastState> {
  final GetForecastUseCase getForecast;

  double? _lastLat;
  double? _lastLon;

  ForecastBloc({required this.getForecast}) : super(const ForecastInitial()) {
    on<LoadForecast>(_onLoadForecast);
    on<RefreshForecast>(_onRefreshForecast);
    on<ToggleForecastView>(_onToggleView);
  }

  Future<void> _onLoadForecast(
      LoadForecast event, Emitter<ForecastState> emit) async {
    emit(const ForecastLoading());
    _lastLat = event.lat;
    _lastLon = event.lon;

    final result =
        await getForecast(ForecastParams(lat: event.lat, lon: event.lon));

    result.fold(
      (failure) => emit(ForecastError(message: failure.message)),
      (forecast) => emit(ForecastLoaded(forecast: forecast)),
    );
  }

  Future<void> _onRefreshForecast(
      RefreshForecast event, Emitter<ForecastState> emit) async {
    if (_lastLat == null || _lastLon == null) return;

    final result =
        await getForecast(ForecastParams(lat: _lastLat!, lon: _lastLon!));

    result.fold(
      (failure) {
        if (state is ForecastLoaded) {
          emit((state as ForecastLoaded).copyWith(isFromCache: true));
        } else {
          emit(ForecastError(message: failure.message));
        }
      },
      (forecast) => emit(ForecastLoaded(forecast: forecast)),
    );
  }

  void _onToggleView(ToggleForecastView event, Emitter<ForecastState> emit) {
    if (state is ForecastLoaded) {
      final current = state as ForecastLoaded;
      emit(current.copyWith(isChartView: !current.isChartView));
    }
  }
}
