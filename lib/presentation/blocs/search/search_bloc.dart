import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/datasources/weather_local_datasource.dart';
import '../../../domain/usecases/search_location.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchLocationUseCase searchLocation;
  final WeatherLocalDataSource localDataSource;

  Timer? _debounceTimer;

  SearchBloc({
    required this.searchLocation,
    required this.localDataSource,
  }) : super(const SearchInitial()) {
    on<SearchQueryChanged>(_onSearchQueryChanged);
    on<ClearSearch>(_onClearSearch);
    on<LoadSearchHistory>(_onLoadSearchHistory);
    on<ClearSearchHistory>(_onClearSearchHistory);
  }

  Future<void> _onSearchQueryChanged(
      SearchQueryChanged event, Emitter<SearchState> emit) async {
    final query = event.query.trim();

    if (query.isEmpty) {
      final history = await localDataSource.getSearchHistory();
      emit(SearchInitial(recentSearches: history));
      return;
    }

    // Debounce: cancel previous timer
    _debounceTimer?.cancel();

    // Use a completer for debounce within bloc
    final completer = Completer<void>();
    _debounceTimer = Timer(
      AppConstants.searchDebounce,
      () => completer.complete(),
    );

    emit(const SearchLoading());

    try {
      await completer.future;
    } catch (_) {
      return;
    }

    final result = await searchLocation(query);

    result.fold(
      (failure) => emit(SearchError(message: failure.message)),
      (locations) {
        if (locations.isEmpty) {
          emit(SearchEmpty(query: query));
        } else {
          emit(SearchResults(results: locations, query: query));
        }
      },
    );
  }

  Future<void> _onClearSearch(
      ClearSearch event, Emitter<SearchState> emit) async {
    _debounceTimer?.cancel();
    final history = await localDataSource.getSearchHistory();
    emit(SearchInitial(recentSearches: history));
  }

  Future<void> _onLoadSearchHistory(
      LoadSearchHistory event, Emitter<SearchState> emit) async {
    final history = await localDataSource.getSearchHistory();
    emit(SearchInitial(recentSearches: history));
  }

  Future<void> _onClearSearchHistory(
      ClearSearchHistory event, Emitter<SearchState> emit) async {
    await localDataSource.clearSearchHistory();
    emit(const SearchInitial());
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
