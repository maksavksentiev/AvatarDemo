import 'package:flutter/material.dart';

/// Centralized spacing and sizing constants.
/// Use these instead of magic numbers for padding, margins, and gaps.
abstract final class AppSpacing {
  AppSpacing._();

  // Base spacing scale (4px grid)
  static const double xs = 2;
  static const double sm = 4;
  static const double md = 8;
  static const double lg = 12;
  static const double xl = 16;
  static const double xxl = 20;
  static const double xxxl = 24;
  static const double xxxxl = 32;

  // Semantic padding
  static const EdgeInsets screenPadding = EdgeInsets.fromLTRB(xl, xxxl, xl, xxxl);
  static const EdgeInsets cardPadding = EdgeInsets.all(md);
  static const EdgeInsets chipPadding = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: md,
  );
  static const EdgeInsets modalPadding = EdgeInsets.fromLTRB(xl, xxl, xl, xxxxl);
  static const EdgeInsets modalMargin = EdgeInsets.only(
    left: xl,
    right: xl,
    bottom: xxxxl,
  );
  static const EdgeInsets titlePadding = EdgeInsets.fromLTRB(xxl, xs, xxl, lg);
  static const EdgeInsets filterBarPadding = EdgeInsets.fromLTRB(xxl, 0, xxl, 0);
  static const EdgeInsets avatarOverlayPadding = EdgeInsets.fromLTRB(md, md, md, md);
  static const EdgeInsets modalButtonPadding = EdgeInsets.fromLTRB(xxl, xxxxl, xxl, xxxl);
  // Gaps
  static const double gapXs = xs;
  static const double gapSm = sm;
  static const double gapMd = md;
  static const double gapLg = lg;
  static const double gapXl = xl;
  static const double gapXxl = xxxl;
  static const double gapXxxl = xxxxl;

  // Component sizes
  static const double avatarOverlayHeight = 60;
  static const double filterChipSize = 36;
  static const double filterChipIconSize = 16;
  static const double filterBadgeSize = 16;
  static const double checkboxSize = 16;
  static const double checkboxIconSize = 12;
  static const double closeButtonSize = 24;
  static const double emptyIllustrationSize = 165;
  static const double emptyIconSize = 80;
  static const double emptyButtonMinWidth = 153;
  static const double emptyButtonMinHeight = 62;

  // Grid
  static const int gridCrossAxisCount = 3;
  static const double gridSpacing = sm;
  static const double gridAspectRatio = 0.737; // 112/152 from design spec

  // Breakpoints for responsive grid
  static const double breakpointTablet = 600;
  static const double breakpointDesktop = 900;

  /// Returns adaptive column count based on available width.
  static int getGridCrossAxisCount(double width) {
    if (width >= breakpointDesktop) return 4;
    if (width >= breakpointTablet) return 3;
    return 3;
  }
}
