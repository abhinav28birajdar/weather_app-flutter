import 'package:flutter/material.dart';

/// Reusable animation constants and utilities
class AppAnimations {
  AppAnimations._();

  // ─── Durations ───
  static const Duration fastest = Duration(milliseconds: 150);
  static const Duration fast = Duration(milliseconds: 300);
  static const Duration normal = Duration(milliseconds: 500);
  static const Duration slow = Duration(milliseconds: 800);
  static const Duration slower = Duration(milliseconds: 1200);
  static const Duration slowest = Duration(milliseconds: 2000);

  // ─── Curves ───
  static const Curve defaultCurve = Curves.easeInOutCubic;
  static const Curve bounceCurve = Curves.elasticOut;
  static const Curve smoothCurve = Curves.easeOutQuart;
  static const Curve springCurve = Curves.easeOutBack;
  static const Curve decelerateCurve = Curves.decelerate;

  // ─── Stagger Delays ───
  static const Duration staggerDelay = Duration(milliseconds: 50);
  static const Duration staggerDelayLong = Duration(milliseconds: 100);

  /// Create a staggered delay for list item animations
  static Duration getStaggerDelay(int index, {Duration? delay}) {
    return (delay ?? staggerDelay) * index;
  }
}

/// Custom page route with fade and slide transition
class FadeSlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadeSlidePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: AppAnimations.normal,
          reverseTransitionDuration: AppAnimations.fast,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: AppAnimations.defaultCurve,
            );
            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.05),
                  end: Offset.zero,
                ).animate(curved),
                child: child,
              ),
            );
          },
        );
}
