import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_colors.dart';
import '../../blocs/settings/settings_bloc.dart';
import '../../blocs/settings/settings_event.dart';
import '../../blocs/settings/settings_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settings) {
          return ListView(
            padding: const EdgeInsets.all(AppConstants.paddingMD),
            children: [
              // ─── Appearance Section ───
              _SectionHeader(title: 'Appearance', isDark: isDark),
              _SettingsCard(
                isDark: isDark,
                children: [
                  // Theme
                  _SettingsDropdown<ThemeModeSetting>(
                    icon: Icons.palette_outlined,
                    label: 'Theme',
                    value: settings.themeMode,
                    items: const [
                      DropdownMenuItem(
                        value: ThemeModeSetting.light,
                        child: Text('Light'),
                      ),
                      DropdownMenuItem(
                        value: ThemeModeSetting.dark,
                        child: Text('Dark'),
                      ),
                      DropdownMenuItem(
                        value: ThemeModeSetting.system,
                        child: Text('System'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        context
                            .read<SettingsBloc>()
                            .add(ChangeThemeMode(themeMode: value));
                      }
                    },
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  // Temperature unit
                  _SettingsDropdown<TemperatureUnit>(
                    icon: Icons.thermostat_outlined,
                    label: 'Temperature',
                    value: settings.temperatureUnit,
                    items: const [
                      DropdownMenuItem(
                        value: TemperatureUnit.celsius,
                        child: Text('Celsius (°C)'),
                      ),
                      DropdownMenuItem(
                        value: TemperatureUnit.fahrenheit,
                        child: Text('Fahrenheit (°F)'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        context
                            .read<SettingsBloc>()
                            .add(ChangeTemperatureUnit(unit: value));
                      }
                    },
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  // Wind speed unit
                  _SettingsDropdown<WindSpeedUnit>(
                    icon: Icons.air_outlined,
                    label: 'Wind Speed',
                    value: settings.windSpeedUnit,
                    items: const [
                      DropdownMenuItem(
                        value: WindSpeedUnit.kmh,
                        child: Text('km/h'),
                      ),
                      DropdownMenuItem(
                        value: WindSpeedUnit.ms,
                        child: Text('m/s'),
                      ),
                      DropdownMenuItem(
                        value: WindSpeedUnit.mph,
                        child: Text('mph'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        context
                            .read<SettingsBloc>()
                            .add(ChangeWindSpeedUnit(unit: value));
                      }
                    },
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  // Pressure unit
                  _SettingsDropdown<PressureUnit>(
                    icon: Icons.speed_outlined,
                    label: 'Pressure',
                    value: settings.pressureUnit,
                    items: const [
                      DropdownMenuItem(
                        value: PressureUnit.hPa,
                        child: Text('hPa'),
                      ),
                      DropdownMenuItem(
                        value: PressureUnit.inHg,
                        child: Text('inHg'),
                      ),
                      DropdownMenuItem(
                        value: PressureUnit.mmHg,
                        child: Text('mmHg'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        context
                            .read<SettingsBloc>()
                            .add(ChangePressureUnit(unit: value));
                      }
                    },
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  // Time format
                  _SettingsDropdown<TimeFormatSetting>(
                    icon: Icons.access_time_outlined,
                    label: 'Time Format',
                    value: settings.timeFormat,
                    items: const [
                      DropdownMenuItem(
                        value: TimeFormatSetting.h24,
                        child: Text('24-hour'),
                      ),
                      DropdownMenuItem(
                        value: TimeFormatSetting.h12,
                        child: Text('12-hour'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        context
                            .read<SettingsBloc>()
                            .add(ChangeTimeFormat(format: value));
                      }
                    },
                    isDark: isDark,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ─── Notifications Section ───
              _SectionHeader(title: 'Notifications', isDark: isDark),
              _SettingsCard(
                isDark: isDark,
                children: [
                  _SettingsToggle(
                    icon: Icons.notifications_outlined,
                    label: 'Weather Alerts',
                    value: settings.weatherAlerts,
                    onChanged: (_) => context
                        .read<SettingsBloc>()
                        .add(const ToggleWeatherAlerts()),
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  _SettingsToggle(
                    icon: Icons.wb_sunny_outlined,
                    label: 'Daily Forecast',
                    value: settings.dailyForecastNotification,
                    onChanged: (_) => context
                        .read<SettingsBloc>()
                        .add(const ToggleDailyNotification()),
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  _SettingsToggle(
                    icon: Icons.warning_amber_outlined,
                    label: 'Severe Weather',
                    value: settings.severeWeatherWarnings,
                    onChanged: (_) => context
                        .read<SettingsBloc>()
                        .add(const ToggleSevereWarnings()),
                    isDark: isDark,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ─── Data & Privacy Section ───
              _SectionHeader(title: 'Data & Privacy', isDark: isDark),
              _SettingsCard(
                isDark: isDark,
                children: [
                  _SettingsAction(
                    icon: Icons.delete_outline,
                    label: 'Clear Cache',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Clear Cache'),
                          content: const Text(
                              'This will clear all cached weather data. Are you sure?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                context
                                    .read<SettingsBloc>()
                                    .add(const ClearAppCache());
                                Navigator.pop(ctx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Cache cleared'),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              child: const Text('Clear'),
                            ),
                          ],
                        ),
                      );
                    },
                    isDark: isDark,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ─── About Section ───
              _SectionHeader(title: 'About', isDark: isDark),
              _SettingsCard(
                isDark: isDark,
                children: [
                  _SettingsInfo(
                    icon: Icons.info_outline,
                    label: 'Version',
                    value: AppConstants.appVersion,
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  _SettingsAction(
                    icon: Icons.privacy_tip_outlined,
                    label: 'Privacy Policy',
                    onTap: () {
                      // TODO: Open privacy policy
                    },
                    isDark: isDark,
                  ),
                  const Divider(height: 1),
                  _SettingsAction(
                    icon: Icons.description_outlined,
                    label: 'Terms of Service',
                    onTap: () {
                      // TODO: Open terms
                    },
                    isDark: isDark,
                  ),
                ],
              ),
              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }
}

// ─── Helper Widgets ───

class _SectionHeader extends StatelessWidget {
  final String title;
  final bool isDark;

  const _SectionHeader({required this.title, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: AppTextStyles.h4(isDark: isDark),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final bool isDark;
  final List<Widget> children;

  const _SettingsCard({
    required this.isDark,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusLG),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsDropdown<T> extends StatelessWidget {
  final IconData icon;
  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final bool isDark;

  const _SettingsDropdown({
    required this.icon,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMedium(isDark: isDark),
            ),
          ),
          DropdownButton<T>(
            value: value,
            items: items,
            onChanged: onChanged,
            underline: const SizedBox.shrink(),
            style: AppTextStyles.bodyMedium(isDark: isDark),
            dropdownColor:
                isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          ),
        ],
      ),
    );
  }
}

class _SettingsToggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isDark;

  const _SettingsToggle({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMedium(isDark: isDark),
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _SettingsAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDark;

  const _SettingsAction({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 22, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyMedium(isDark: isDark),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isDark
                  ? AppColors.textTertiaryDark
                  : AppColors.textTertiaryLight,
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;

  const _SettingsInfo({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMedium(isDark: isDark),
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodySmall(isDark: isDark),
          ),
        ],
      ),
    );
  }
}
