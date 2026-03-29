import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_time_utils.dart';
import '../../../core/utils/weather_utils.dart';
import '../../../domain/entities/weather_entity.dart';
import '../../blocs/weather/weather_bloc.dart';
import '../../blocs/weather/weather_event.dart';
import '../../blocs/weather/weather_state.dart';
import '../../blocs/forecast/forecast_bloc.dart';
import '../../blocs/forecast/forecast_event.dart';
import '../../blocs/forecast/forecast_state.dart';
import '../../blocs/location/location_bloc.dart';
import '../../blocs/location/location_event.dart';
import '../../blocs/location/location_state.dart';
import '../../blocs/settings/settings_bloc.dart';
import '../../blocs/settings/settings_state.dart';
import '../../widgets/weather_icon.dart';
import '../../widgets/temperature_display.dart';
import '../../widgets/weather_detail_card.dart';
import '../../widgets/hourly_forecast_widget.dart';
import '../../widgets/daily_forecast_widget.dart';
import '../../widgets/gradient_background.dart';
import '../../widgets/loading_widgets.dart';
import '../../widgets/error_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _refreshController;

  @override
  void initState() {
    super.initState();
    _refreshController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    // Request current location on start
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        context.read<LocationBloc>().add(const GetCurrentLocationEvent());
      }
    });

    // Set timeout for location loading - fallback to default if it takes too long
    Future.delayed(const Duration(seconds: 12), () {
      if (mounted) {
        final locationState = context.read<LocationBloc>().state;
        if (locationState is LocationInitial ||
            locationState is LocationLoading) {
          context.read<LocationBloc>().add(const LoadDefaultLocationEvent());
        }
      }
    });
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  void _onLocationLoaded(double lat, double lon) {
    context.read<WeatherBloc>().add(LoadWeather(lat: lat, lon: lon));
    context.read<ForecastBloc>().add(LoadForecast(lat: lat, lon: lon));
  }

  Future<void> _onRefresh() async {
    _refreshController.repeat();
    context.read<WeatherBloc>().add(const RefreshWeather());
    context.read<ForecastBloc>().add(const RefreshForecast());
    await Future.delayed(const Duration(seconds: 1));
    _refreshController.reset();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<LocationBloc, LocationState>(
          listener: (context, state) {
            if (state is LocationLoaded) {
              _onLocationLoaded(
                state.currentLocation.lat,
                state.currentLocation.lon,
              );
            }
          },
        ),
      ],
      child: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, weatherState) {
          if (weatherState is WeatherLoaded) {
            return _buildWeatherContent(weatherState.weather);
          }
          if (weatherState is WeatherError) {
            return Scaffold(
              body: ApiErrorWidget(
                message: weatherState.message,
                onRetry: () => context
                    .read<LocationBloc>()
                    .add(const GetCurrentLocationEvent()),
              ),
            );
          }

          // Check location state for permission errors
          return BlocBuilder<LocationBloc, LocationState>(
            builder: (context, locationState) {
              if (locationState is LocationPermissionDenied) {
                return Scaffold(
                  body: LocationErrorWidget(
                    message: locationState.message,
                    onRetry: () => context
                        .read<LocationBloc>()
                        .add(const GetCurrentLocationEvent()),
                    onSearchManually: () =>
                        Navigator.pushNamed(context, '/search'),
                  ),
                );
              }
              if (locationState is LocationError) {
                return Scaffold(
                  body: LocationErrorWidget(
                    message: locationState.message,
                    onRetry: () => context
                        .read<LocationBloc>()
                        .add(const GetCurrentLocationEvent()),
                    onSearchManually: () =>
                        Navigator.pushNamed(context, '/search'),
                  ),
                );
              }
              return Scaffold(
                body: WeatherSkeletonScreen(),
                floatingActionButton: FloatingActionButton(
                  onPressed: () => Navigator.pushNamed(context, '/search'),
                  tooltip: 'Search Location',
                  child: const Icon(Icons.search),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildWeatherContent(WeatherEntity weather) {
    final settings = context.watch<SettingsBloc>().state;

    return GradientBackground(
      condition: weather.condition,
      time: DateTime.now(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: RefreshIndicator(
          onRefresh: _onRefresh,
          color: AppColors.primary,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              // Collapsing App Bar
              SliverAppBar(
                expandedHeight: 400,
                floating: false,
                pinned: true,
                stretch: true,
                backgroundColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: const [
                    StretchMode.zoomBackground,
                    StretchMode.fadeTitle,
                  ],
                  background: _buildHeroSection(weather, settings),
                ),
                actions: [
                  // Refresh button
                  AnimatedBuilder(
                    animation: _refreshController,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _refreshController.value * 6.28,
                        child: IconButton(
                          icon: const Icon(Icons.refresh, color: Colors.white),
                          onPressed: _onRefresh,
                        ),
                      );
                    },
                  ),
                  // Settings
                  IconButton(
                    icon: const Icon(Icons.settings_outlined,
                        color: Colors.white),
                    onPressed: () => Navigator.pushNamed(context, '/settings'),
                  ),
                ],
              ),

              // Weather Details Grid
              SliverPadding(
                padding: const EdgeInsets.all(AppConstants.paddingMD),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.5,
                  ),
                  delegate: SliverChildListDelegate(
                    _buildDetailCards(weather, settings),
                  ),
                ),
              ),

              // Hourly Forecast
              SliverToBoxAdapter(
                child: BlocBuilder<ForecastBloc, ForecastState>(
                  builder: (context, state) {
                    if (state is ForecastLoaded) {
                      return Padding(
                        padding: const EdgeInsets.only(
                            bottom: AppConstants.paddingMD),
                        child: HourlyForecastWidget(
                          forecasts: state.forecast.hourlyForecasts,
                        ),
                      );
                    }
                    return const HourlyForecastSkeleton();
                  },
                ),
              ),

              // Daily Forecast
              SliverToBoxAdapter(
                child: BlocBuilder<ForecastBloc, ForecastState>(
                  builder: (context, state) {
                    if (state is ForecastLoaded) {
                      return Padding(
                        padding: const EdgeInsets.only(
                            bottom: AppConstants.paddingXL),
                        child: DailyForecastWidget(
                          forecasts: state.forecast.dailyForecasts,
                          onDayTap: (day) => Navigator.pushNamed(
                            context,
                            '/forecast',
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),

              // Bottom spacing
              const SliverPadding(padding: EdgeInsets.only(bottom: 32)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(WeatherEntity weather, SettingsState settings) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            // Location
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/search'),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on,
                      color: Colors.white70, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    weather.cityName,
                    style: AppTextStyles.locationTitle(),
                  ),
                  if (weather.country.isNotEmpty) ...[
                    Text(
                      ', ${weather.country}',
                      style: AppTextStyles.bodyMedium()
                          .copyWith(color: Colors.white70),
                    ),
                  ],
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_drop_down, color: Colors.white70),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              DateTimeUtils.formatFullDate(DateTime.now()),
              style: AppTextStyles.bodySmall().copyWith(color: Colors.white60),
            ),
            const SizedBox(height: 24),
            // Temperature
            TemperatureDisplay.hero(
              temperature: weather.temperature,
              useMetric: settings.useMetric,
            ),
            const SizedBox(height: 8),
            // Weather icon
            WeatherIconWidget.large(
              condition: weather.condition,
              isNight: weather.isNight,
            ),
            const SizedBox(height: 8),
            // Condition text
            Text(
              weather.description
                  .split(' ')
                  .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
                  .join(' '),
              style: AppTextStyles.weatherCondition(),
            ),
            const SizedBox(height: 4),
            Text(
              'Feels like ${WeatherUtils.formatTemperature(weather.feelsLike, useMetric: settings.useMetric)}',
              style: AppTextStyles.bodySmall().copyWith(color: Colors.white60),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDetailCards(
      WeatherEntity weather, SettingsState settings) {
    return [
      WeatherDetailCard(
        icon: Icons.water_drop_outlined,
        label: 'Humidity',
        value: '${weather.humidity}%',
        subtitle: WeatherUtils.getHumidityDescription(weather.humidity),
        iconColor: AppColors.rainyIcon,
      ),
      WeatherDetailCard(
        icon: Icons.air_outlined,
        label: 'Wind',
        value: WeatherUtils.formatWindSpeed(
          weather.windSpeed,
          unit: settings.windSpeedUnitString,
        ),
        subtitle: WeatherUtils.getWindDirection(weather.windDirection),
        iconColor: AppColors.textSecondaryDark,
      ),
      WeatherDetailCard(
        icon: Icons.wb_sunny_outlined,
        label: 'UV Index',
        value: weather.uvIndex.toStringAsFixed(1),
        subtitle: WeatherUtils.getUvLevel(weather.uvIndex),
        iconColor: AppColors.sunnyIcon,
      ),
      WeatherDetailCard(
        icon: Icons.visibility_outlined,
        label: 'Visibility',
        value: WeatherUtils.formatVisibility(weather.visibility),
        iconColor: AppColors.cloudyIcon,
      ),
      WeatherDetailCard(
        icon: Icons.speed_outlined,
        label: 'Pressure',
        value: WeatherUtils.formatPressure(
          weather.pressure,
          unit: settings.pressureUnitString,
        ),
        iconColor: AppColors.stormyIcon,
      ),
      WeatherDetailCard(
        icon: Icons.wb_twilight_outlined,
        label: 'Sunrise / Sunset',
        value: DateTimeUtils.formatTime(
          weather.sunrise,
          use24Hour: settings.use24Hour,
        ),
        subtitle:
            '↓ ${DateTimeUtils.formatTime(weather.sunset, use24Hour: settings.use24Hour)}',
        iconColor: AppColors.sunnyIcon,
      ),
    ];
  }
}
