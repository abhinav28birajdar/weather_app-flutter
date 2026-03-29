import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_time_utils.dart';
import '../../../core/utils/weather_utils.dart';
import '../../../domain/entities/forecast_entity.dart';
import '../../blocs/forecast/forecast_bloc.dart';
import '../../blocs/forecast/forecast_event.dart';
import '../../blocs/forecast/forecast_state.dart';
import '../../blocs/settings/settings_bloc.dart';
import '../../widgets/weather_icon.dart';
import '../../widgets/error_widgets.dart';
import '../../widgets/loading_widgets.dart';

class ForecastScreen extends StatefulWidget {
  const ForecastScreen({super.key});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  int? _expandedDayIndex;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = context.watch<SettingsBloc>().state;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Forecast'),
        actions: [
          BlocBuilder<ForecastBloc, ForecastState>(
            builder: (context, state) {
              if (state is ForecastLoaded) {
                return IconButton(
                  icon: Icon(
                    state.isChartView
                        ? Icons.list_rounded
                        : Icons.show_chart_rounded,
                  ),
                  onPressed: () => context
                      .read<ForecastBloc>()
                      .add(const ToggleForecastView()),
                  tooltip: state.isChartView ? 'List view' : 'Chart view',
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<ForecastBloc, ForecastState>(
        builder: (context, state) {
          if (state is ForecastLoading) {
            return const WeatherSkeletonScreen();
          }
          if (state is ForecastError) {
            return ApiErrorWidget(
              message: state.message,
              onRetry: () =>
                  context.read<ForecastBloc>().add(const RefreshForecast()),
            );
          }
          if (state is ForecastLoaded) {
            if (state.isChartView) {
              return _buildChartView(state.forecast, isDark, settings);
            }
            return _buildListView(state.forecast, isDark, settings);
          }
          return const EmptyStateWidget();
        },
      ),
    );
  }

  Widget _buildListView(
      ForecastResponseEntity forecast, bool isDark, dynamic settings) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.paddingMD),
      itemCount: forecast.dailyForecasts.length,
      itemBuilder: (context, index) {
        final day = forecast.dailyForecasts[index];
        final isExpanded = _expandedDayIndex == index;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusXL),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Main row
              InkWell(
                onTap: () {
                  setState(() {
                    _expandedDayIndex = isExpanded ? null : index;
                  });
                },
                borderRadius:
                    BorderRadius.circular(AppConstants.borderRadiusXL),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateTimeUtils.formatDayShort(day.date),
                              style: AppTextStyles.h4(isDark: isDark),
                            ),
                            Text(
                              DateTimeUtils.formatDate(day.date),
                              style: AppTextStyles.caption(isDark: isDark),
                            ),
                          ],
                        ),
                      ),
                      WeatherIconWidget(
                        condition: day.condition,
                        size: 48,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            WeatherUtils.formatTempValue(
                              day.tempMax,
                              useMetric: settings.useMetric,
                            ),
                            style: AppTextStyles.h4(isDark: isDark),
                          ),
                          Text(
                            WeatherUtils.formatTempValue(
                              day.tempMin,
                              useMetric: settings.useMetric,
                            ),
                            style: AppTextStyles.bodySmall(isDark: isDark),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 300),
                        child: const Icon(Icons.keyboard_arrow_down, size: 24),
                      ),
                    ],
                  ),
                ),
              ),
              // Expanded details
              AnimatedCrossFade(
                firstChild: const SizedBox.shrink(),
                secondChild: _buildExpandedDetails(day, isDark, settings),
                crossFadeState: isExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildExpandedDetails(
      DailyForecastEntity day, bool isDark, dynamic settings) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          const SizedBox(height: 8),
          // Details row
          Row(
            children: [
              _DetailChip(
                icon: Icons.water_drop,
                label: '${day.humidity}%',
                isDark: isDark,
              ),
              const SizedBox(width: 12),
              _DetailChip(
                icon: Icons.air,
                label: WeatherUtils.formatWindSpeed(day.windSpeed,
                    unit: settings.windSpeedUnitString),
                isDark: isDark,
              ),
              if (day.precipitationProbability != null) ...[
                const SizedBox(width: 12),
                _DetailChip(
                  icon: Icons.umbrella,
                  label: '${(day.precipitationProbability! * 100).round()}%',
                  isDark: isDark,
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(
            day.description
                .split(' ')
                .map((w) => w.isNotEmpty
                    ? '${w[0].toUpperCase()}${w.substring(1)}'
                    : '')
                .join(' '),
            style: AppTextStyles.bodyMedium(isDark: isDark),
          ),
          // Hourly breakdown for this day
          if (day.hourlyForecasts.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Hourly Breakdown',
              style: AppTextStyles.label(isDark: isDark),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: day.hourlyForecasts.length,
                itemBuilder: (context, index) {
                  final hour = day.hourlyForecasts[index];
                  return Container(
                    width: 60,
                    margin: const EdgeInsets.only(right: 8),
                    child: Column(
                      children: [
                        Text(
                          DateTimeUtils.formatHour(
                            hour.dateTime,
                            use24Hour: settings.use24Hour,
                          ),
                          style: AppTextStyles.caption(isDark: isDark),
                        ),
                        WeatherIconWidget.small(condition: hour.condition),
                        Text(
                          WeatherUtils.formatTempValue(
                            hour.temperature,
                            useMetric: settings.useMetric,
                          ),
                          style: AppTextStyles.bodySmall(isDark: isDark)
                              .copyWith(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildChartView(
      ForecastResponseEntity forecast, bool isDark, dynamic settings) {
    final daily = forecast.dailyForecasts;
    if (daily.isEmpty) return const EmptyStateWidget();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMD),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Temperature Trend',
            style: AppTextStyles.h3(isDark: isDark),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 250,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 5,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDark ? Colors.white10 : Colors.grey[200]!,
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.round()}°',
                          style: AppTextStyles.caption(isDark: isDark),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < daily.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              DateTimeUtils.formatDayShort(daily[index].date),
                              style: AppTextStyles.caption(isDark: isDark),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  // Max temperature line
                  LineChartBarData(
                    spots: List.generate(
                      daily.length,
                      (i) => FlSpot(i.toDouble(), daily[i].tempMax),
                    ),
                    isCurved: true,
                    color: AppColors.alertWarning,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.alertWarning.withValues(alpha: 0.1),
                    ),
                  ),
                  // Min temperature line
                  LineChartBarData(
                    spots: List.generate(
                      daily.length,
                      (i) => FlSpot(i.toDouble(), daily[i].tempMin),
                    ),
                    isCurved: true,
                    color: AppColors.primary,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primary.withValues(alpha: 0.1),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (spots) {
                      return spots.map((spot) {
                        final isMax = spot.barIndex == 0;
                        return LineTooltipItem(
                          '${isMax ? "High" : "Low"}: ${spot.y.round()}°',
                          TextStyle(
                            color: isMax
                                ? AppColors.alertWarning
                                : AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),
              ),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOutCubic,
            ),
          ),
          const SizedBox(height: 32),
          // Precipitation chart
          Text(
            'Precipitation Probability',
            style: AppTextStyles.h3(isDark: isDark),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 25,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDark ? Colors.white10 : Colors.grey[200]!,
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.round()}%',
                          style: AppTextStyles.caption(isDark: isDark),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < daily.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              DateTimeUtils.formatDayShort(daily[index].date),
                              style: AppTextStyles.caption(isDark: isDark),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                maxY: 100,
                barGroups: List.generate(
                  daily.length,
                  (i) => BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: (daily[i].precipitationProbability ?? 0) * 100,
                        color: AppColors.rainyIcon,
                        width: 20,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6)),
                      ),
                    ],
                  ),
                ),
              ),
              duration: const Duration(milliseconds: 800),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDark;

  const _DetailChip({
    required this.icon,
    required this.label,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? AppColors.glassWhite : AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(label, style: AppTextStyles.caption(isDark: isDark)),
        ],
      ),
    );
  }
}
