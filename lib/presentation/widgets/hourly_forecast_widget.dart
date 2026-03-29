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

/// Horizontal scrolling hourly forecast widget
class HourlyForecastWidget extends StatelessWidget {
  final List<ForecastEntity> forecasts;
  final ValueChanged<ForecastEntity>? onItemTap;

  const HourlyForecastWidget({
    super.key,
    required this.forecasts,
    this.onItemTap,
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
          child: Text(
            'Hourly Forecast',
            style: AppTextStyles.h4(isDark: isDark),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding:
                const EdgeInsets.symmetric(horizontal: AppConstants.paddingMD),
            itemCount: forecasts.length.clamp(0, 24),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              final forecast = forecasts[index];
              final isNow = index == 0;

              return _HourlyItem(
                forecast: forecast,
                isNow: isNow,
                isDark: isDark,
                settings: settings,
                onTap: onItemTap != null ? () => onItemTap!(forecast) : null,
                index: index,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _HourlyItem extends StatelessWidget {
  final ForecastEntity forecast;
  final bool isNow;
  final bool isDark;
  final SettingsState settings;
  final VoidCallback? onTap;
  final int index;

  const _HourlyItem({
    required this.forecast,
    required this.isNow,
    required this.isDark,
    required this.settings,
    this.onTap,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 72,
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isNow
              ? AppColors.primary.withValues(alpha: 0.2)
              : (isDark
                  ? AppColors.glassWhite
                  : AppColors.surfaceLight.withValues(alpha: 0.8)),
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLG),
          border: isNow
              ? Border.all(
                  color: AppColors.primary.withValues(alpha: 0.5),
                  width: 1.5,
                )
              : Border.all(
                  color: isDark
                      ? AppColors.glassBorder
                      : Colors.grey.withValues(alpha: 0.1),
                ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              isNow
                  ? 'Now'
                  : DateTimeUtils.formatHour(
                      forecast.dateTime,
                      use24Hour: settings.use24Hour,
                    ),
              style: AppTextStyles.caption(isDark: isDark).copyWith(
                fontWeight: isNow ? FontWeight.w700 : FontWeight.w500,
                color: isNow ? AppColors.primary : null,
              ),
            ),
            WeatherIconWidget.small(
              condition: forecast.condition,
            ),
            Text(
              WeatherUtils.formatTempValue(
                forecast.temperature,
                useMetric: settings.useMetric,
              ),
              style: AppTextStyles.bodyMedium(isDark: isDark).copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            if (forecast.precipitationProbability != null &&
                forecast.precipitationProbability! > 0)
              Text(
                '${(forecast.precipitationProbability! * 100).round()}%',
                style: AppTextStyles.overline(isDark: isDark).copyWith(
                  color: AppColors.rainyIcon,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
