import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/date_time_utils.dart';
import '../../core/utils/weather_utils.dart';
import '../../domain/entities/forecast_entity.dart';
import '../blocs/settings/settings_state.dart';
import '../blocs/settings/settings_bloc.dart';
import 'weather_icon.dart';

/// Daily forecast list/card widget
class DailyForecastWidget extends StatelessWidget {
  final List<DailyForecastEntity> forecasts;
  final ValueChanged<DailyForecastEntity>? onDayTap;

  const DailyForecastWidget({
    super.key,
    required this.forecasts,
    this.onDayTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = context.watch<SettingsBloc>().state;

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
                '${forecasts.length}-Day Forecast',
                style: AppTextStyles.h4(isDark: isDark),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding:
              const EdgeInsets.symmetric(horizontal: AppConstants.paddingMD),
          itemCount: forecasts.length.clamp(0, 7),
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final forecast = forecasts[index];
            return _DailyForecastItem(
              forecast: forecast,
              isDark: isDark,
              settings: settings,
              onTap: onDayTap != null ? () => onDayTap!(forecast) : null,
            );
          },
        ),
      ],
    );
  }
}

class _DailyForecastItem extends StatelessWidget {
  final DailyForecastEntity forecast;
  final bool isDark;
  final SettingsState settings;
  final VoidCallback? onTap;

  const _DailyForecastItem({
    required this.forecast,
    required this.isDark,
    required this.settings,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusLG),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.glassWhite
                : AppColors.surfaceLight.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusLG),
            border: Border.all(
              color: isDark
                  ? AppColors.glassBorder
                  : Colors.grey.withValues(alpha: 0.1),
            ),
          ),
          child: Row(
            children: [
              // Day name
              SizedBox(
                width: 60,
                child: Text(
                  DateTimeUtils.formatDayShort(forecast.date),
                  style: AppTextStyles.bodyMedium(isDark: isDark)
                      .copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              // Weather icon
              WeatherIconWidget.small(condition: forecast.condition),
              const SizedBox(width: 12),
              // Precipitation
              SizedBox(
                width: 40,
                child: forecast.precipitationProbability != null &&
                        forecast.precipitationProbability! > 0
                    ? Row(
                        children: [
                          const Icon(
                            Icons.water_drop,
                            size: 12,
                            color: AppColors.rainyIcon,
                          ),
                          Text(
                            '${(forecast.precipitationProbability! * 100).round()}%',
                            style: AppTextStyles.caption(isDark: isDark)
                                .copyWith(color: AppColors.rainyIcon),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
              const Spacer(),
              // Temperature range
              Text(
                WeatherUtils.formatTempValue(
                  forecast.tempMax,
                  useMetric: settings.useMetric,
                ),
                style: AppTextStyles.bodyMedium(isDark: isDark)
                    .copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(width: 12),
              // Temperature bar
              SizedBox(
                width: 60,
                child: _TemperatureBar(
                  min: forecast.tempMin,
                  max: forecast.tempMax,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                WeatherUtils.formatTempValue(
                  forecast.tempMin,
                  useMetric: settings.useMetric,
                ),
                style: AppTextStyles.bodySmall(isDark: isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TemperatureBar extends StatelessWidget {
  final double min;
  final double max;

  const _TemperatureBar({required this.min, required this.max});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(2),
        gradient: LinearGradient(
          colors: [
            AppColors.getTemperatureColor(min),
            AppColors.getTemperatureColor(max),
          ],
        ),
      ),
    );
  }
}
