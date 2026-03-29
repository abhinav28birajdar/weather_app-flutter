import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object?> get props => [];
}

class SearchQueryChanged extends SearchEvent {
  final String query;

  const SearchQueryChanged({required this.query});

  @override
  List<Object?> get props => [query];
}

class ClearSearch extends SearchEvent {
  const ClearSearch();
}

class LoadSearchHistory extends SearchEvent {
  const LoadSearchHistory();
}

class ClearSearchHistory extends SearchEvent {
  const ClearSearchHistory();
}
