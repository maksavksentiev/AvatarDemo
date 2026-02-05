import 'package:flutter/material.dart';

/// Centralized border radius constants.
abstract final class AppRadius {
  AppRadius._();

  static const double sm = 4;
  static const double md = 8;
  static const double lg = 10;
  static const double xl = 12;
  static const double xxl = 16;
  static const double pill = 31;
  static const double full = 100;

  static BorderRadius get card => BorderRadius.circular(md);
  static BorderRadius get chip => BorderRadius.circular(md);
  static BorderRadius get clearButton => BorderRadius.circular(md);
  static BorderRadius get modal => BorderRadius.circular(xxl);
  static BorderRadius get checkbox => BorderRadius.circular(sm);
  static BorderRadius get primaryButton => BorderRadius.circular(full);
  static BorderRadius get secondaryButton => BorderRadius.circular(pill);
}
