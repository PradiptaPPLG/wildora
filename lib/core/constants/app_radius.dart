import 'package:flutter/material.dart';

/// Radius constants for consistent rounding across the app
class AppRadius {
  AppRadius._();

  /// 4.0
  static const double xs = 4.0;
  
  /// 8.0
  static const double sm = 8.0;
  
  /// 12.0
  static const double md = 12.0;
  
  /// 16.0
  static const double lg = 16.0;
  
  /// 24.0
  static const double xl = 24.0;
  
  /// 32.0
  static const double xxl = 32.0;

  static BorderRadius get brXs => BorderRadius.circular(xs);
  static BorderRadius get brSm => BorderRadius.circular(sm);
  static BorderRadius get brMd => BorderRadius.circular(md);
  static BorderRadius get brLg => BorderRadius.circular(lg);
  static BorderRadius get brXl => BorderRadius.circular(xl);
  static BorderRadius get brMax => BorderRadius.circular(999);
}
