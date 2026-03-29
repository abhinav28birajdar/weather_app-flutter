import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/asset_paths.dart';
import '../../core/theme/app_text_styles.dart';

/// No internet connection error widget
class NoInternetWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const NoInternetWidget({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return _ErrorBaseWidget(
      icon: Icons.wifi_off_rounded,
      title: 'No Internet Connection',
      message: 'Please check your connection and try again.',
      onRetry: onRetry,
    );
  }
}

/// Location error widget
class LocationErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final VoidCallback? onSearchManually;

  const LocationErrorWidget({
    super.key,
    this.message = 'Unable to get your location',
    this.onRetry,
    this.onSearchManually,
  });

  @override
  Widget build(BuildContext context) {
    return _ErrorBaseWidget(
      icon: Icons.location_off_rounded,
      title: 'Location Error',
      message: message,
      onRetry: onRetry,
      secondaryAction: onSearchManually != null
          ? TextButton.icon(
              onPressed: onSearchManually,
              icon: const Icon(Icons.search),
              label: const Text('Search manually'),
            )
          : null,
    );
  }
}

/// API error widget
class ApiErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ApiErrorWidget({
    super.key,
    this.message = 'Failed to load weather data',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return _ErrorBaseWidget(
      lottieAsset: AssetPaths.error,
      title: 'Something Went Wrong',
      message: message,
      onRetry: onRetry,
    );
  }
}

/// Empty state widget
class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String message;
  final IconData? icon;

  const EmptyStateWidget({
    super.key,
    this.title = 'No Data',
    this.message = 'No weather data available',
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return _ErrorBaseWidget(
      lottieAsset: AssetPaths.noData,
      title: title,
      message: message,
    );
  }
}

/// Base error/empty widget
class _ErrorBaseWidget extends StatelessWidget {
  final IconData? icon;
  final String? lottieAsset;
  final String title;
  final String message;
  final VoidCallback? onRetry;
  final Widget? secondaryAction;

  const _ErrorBaseWidget({
    this.icon,
    this.lottieAsset,
    required this.title,
    required this.message,
    this.onRetry,
    this.secondaryAction,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (lottieAsset != null)
              Lottie.asset(
                lottieAsset!,
                width: 150,
                height: 150,
                errorBuilder: (_, __, ___) => Icon(
                  icon ?? Icons.error_outline,
                  size: 80,
                  color: isDark ? Colors.white38 : Colors.grey[400],
                ),
              )
            else if (icon != null)
              Icon(
                icon,
                size: 80,
                color: isDark ? Colors.white38 : Colors.grey[400],
              ),
            const SizedBox(height: 24),
            Text(
              title,
              style: AppTextStyles.h3(isDark: isDark),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppTextStyles.bodyMedium(isDark: isDark).copyWith(
                color: isDark ? Colors.white54 : Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            if (onRetry != null)
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            if (secondaryAction != null) ...[
              const SizedBox(height: 8),
              secondaryAction!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Offline banner widget
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      color: Colors.orange[700],
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wifi_off, size: 16, color: Colors.white),
          SizedBox(width: 8),
          Text(
            'You are offline',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
