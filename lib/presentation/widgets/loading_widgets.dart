import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/constants/app_constants.dart';

/// Shimmer loading placeholder for weather content
class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    this.width = double.infinity,
    this.height = 20,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
      highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

/// Skeleton screen for the home page
class WeatherSkeletonScreen extends StatelessWidget {
  const WeatherSkeletonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.paddingMD),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            // Location
            const ShimmerLoading(width: 150, height: 24),
            const SizedBox(height: 8),
            const ShimmerLoading(width: 100, height: 16),
            const SizedBox(height: 40),
            // Temperature
            const ShimmerLoading(width: 120, height: 80),
            const SizedBox(height: 16),
            // Weather icon placeholder
            const ShimmerLoading(width: 100, height: 100, borderRadius: 50),
            const SizedBox(height: 16),
            const ShimmerLoading(width: 140, height: 20),
            const SizedBox(height: 8),
            const ShimmerLoading(width: 100, height: 16),
            const SizedBox(height: 40),
            // Detail cards grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: List.generate(
                6,
                (_) => ShimmerLoading(
                  height: 100,
                  borderRadius: AppConstants.borderRadiusXL,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for hourly forecast
class HourlyForecastSkeleton extends StatelessWidget {
  const HourlyForecastSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingMD),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Column(
              children: const [
                ShimmerLoading(width: 50, height: 16),
                SizedBox(height: 8),
                ShimmerLoading(width: 40, height: 40, borderRadius: 20),
                SizedBox(height: 8),
                ShimmerLoading(width: 40, height: 16),
                SizedBox(height: 4),
                ShimmerLoading(width: 30, height: 12),
              ],
            ),
          );
        },
      ),
    );
  }
}
