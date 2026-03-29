import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/location_entity.dart';
import '../../blocs/search/search_bloc.dart';
import '../../blocs/search/search_event.dart';
import '../../blocs/search/search_state.dart';
import '../../blocs/location/location_bloc.dart';
import '../../blocs/location/location_event.dart';
import '../../blocs/weather/weather_bloc.dart';
import '../../blocs/weather/weather_event.dart';
import '../../blocs/forecast/forecast_bloc.dart';
import '../../blocs/forecast/forecast_event.dart';
import '../../widgets/error_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(const LoadSearchHistory());
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onLocationSelected(LocationEntity location) {
    // Update weather for selected location
    context.read<WeatherBloc>().add(UpdateLocation(
          lat: location.lat,
          lon: location.lon,
          cityName: location.name,
        ));
    context.read<ForecastBloc>().add(LoadForecast(
          lat: location.lat,
          lon: location.lon,
        ));

    Navigator.pop(context);
  }

  void _onSaveLocation(LocationEntity location) {
    context.read<LocationBloc>().add(SaveLocationEvent(
          location: location.copyWith(isFavorite: true),
        ));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${location.name} saved'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Location'),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMD),
            child: TextField(
              controller: _searchController,
              focusNode: _focusNode,
              onChanged: (query) {
                context
                    .read<SearchBloc>()
                    .add(SearchQueryChanged(query: query));
              },
              decoration: InputDecoration(
                hintText: 'Search city or location...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          context.read<SearchBloc>().add(const ClearSearch());
                        },
                      )
                    : null,
              ),
            ),
          ),

          // Results
          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (state is SearchError) {
                  return ApiErrorWidget(message: state.message);
                }
                if (state is SearchEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: isDark ? Colors.white24 : Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No results for "${state.query}"',
                          style: AppTextStyles.bodyMedium(isDark: isDark),
                        ),
                      ],
                    ),
                  );
                }
                if (state is SearchResults) {
                  return _buildSearchResults(state.results, isDark);
                }
                if (state is SearchInitial) {
                  return _buildInitialState(state.recentSearches, isDark);
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(List<LocationEntity> results, bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingMD),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final location = results[index];
        return _LocationResultTile(
          location: location,
          isDark: isDark,
          onTap: () => _onLocationSelected(location),
          onSave: () => _onSaveLocation(location),
        );
      },
    );
  }

  Widget _buildInitialState(List<String> recentSearches, bool isDark) {
    if (recentSearches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search,
              size: 64,
              color: isDark ? Colors.white24 : Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'Search for a city or location',
              style: AppTextStyles.bodyMedium(isDark: isDark),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: AppConstants.paddingMD),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Searches',
                style: AppTextStyles.h4(isDark: isDark),
              ),
              TextButton(
                onPressed: () =>
                    context.read<SearchBloc>().add(const ClearSearchHistory()),
                child: const Text('Clear'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding:
                const EdgeInsets.symmetric(horizontal: AppConstants.paddingMD),
            itemCount: recentSearches.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const Icon(Icons.history),
                title: Text(recentSearches[index]),
                onTap: () {
                  _searchController.text = recentSearches[index];
                  context
                      .read<SearchBloc>()
                      .add(SearchQueryChanged(query: recentSearches[index]));
                },
                trailing: IconButton(
                  icon: const Icon(Icons.north_west, size: 16),
                  onPressed: () {
                    _searchController.text = recentSearches[index];
                    context
                        .read<SearchBloc>()
                        .add(SearchQueryChanged(query: recentSearches[index]));
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _LocationResultTile extends StatelessWidget {
  final LocationEntity location;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onSave;

  const _LocationResultTile({
    required this.location,
    required this.isDark,
    required this.onTap,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: const CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Icon(Icons.location_on, color: Colors.white),
        ),
        title: Text(
          location.name,
          style: AppTextStyles.bodyLarge(isDark: isDark)
              .copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          [
            if (location.state != null) location.state,
            if (location.country != null) location.country,
          ].join(', '),
          style: AppTextStyles.bodySmall(isDark: isDark),
        ),
        trailing: IconButton(
          icon: Icon(
            location.isFavorite ? Icons.bookmark : Icons.bookmark_border,
            color: location.isFavorite ? AppColors.primary : null,
          ),
          onPressed: onSave,
        ),
      ),
    );
  }
}
