import 'package:flutter/material.dart';

/// OmniDrop Brand Colors
/// All color definitions consolidated from AppConstants
class _OmniDropColors {
  // CORE BRAND COLORS
  // Yellow family - primary brand color
  static const Color appYellow = Color(
    0xFFFFF085,
  ); // Main yellow - adjusted closer to light yellow
  static const Color appLightYellow = Color(
    0xFFFFF0A3,
  ); // Light yellow (for backgrounds)

  // Red family - secondary brand color
  static const Color appRed = Color(0xFF74030A); // Main red
  static const Color appLightRed = Color(0xFFAD3941); // Light red (for accents)

  // Blue family - tertiary brand color
  static const Color appBlue = Color(0xFF253551); // Main blue
  static const Color appLightBlue = Color(
    0xFF4C618A,
  ); // Light blue (for UI elements)

  // Neutrals
  static const Color appBlack = Color(0xFF000000); // Pure black
  static const Color appBlackGrey = Color(0xFF333333); // Near black for text
  static const Color appWhite = Color(0xFFFFFFFF); // Pure white
  // Additional greys for UI elements
  static const Color appGrey10 = Color(0xFFF5F5F5); // 10% grey
  static const Color appGrey20 = Color(0xFFE0E0E0); // 20% grey
  static const Color appGrey40 = Color(0xFFB3B3B3); // 40% grey
  static const Color appGrey70 = Color(0xFF666666); // 70% grey

  // STATE INDICATORS
  static const Color appSuccess = Color(0xFF407A3C); // Green in blue family hue
  static const Color appError = Color(0xFF74030A); // Using main red for errors
  static const Color appInfo = Color(0xFF4C618A); // Using light blue for info
}

/// Design tokens extension for consistent theming across the app
@immutable
class OmniDropDesignTokens extends ThemeExtension<OmniDropDesignTokens> {
  // Semantic colors
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;
  final Color onInfo;
  final Color infoContainer;
  final Color onInfoContainer;

  // Status colors for admin features
  final Color pending;
  final Color onPending;
  final Color pendingContainer;
  final Color onPendingContainer;
  final Color active;
  final Color onActive;
  final Color activeContainer;
  final Color onActiveContainer;
  final Color inactive;
  final Color onInactive;
  final Color inactiveContainer;
  final Color onInactiveContainer;

  // Corner radius system (modern, less blocky)
  final double radiusXs;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusXl;
  final double radiusFull;

  // Spacing system (based on 4px unit)
  final double space1;
  final double space2;
  final double space3;
  final double space4;
  final double space5;
  final double space6;
  final double space8;
  final double space12;

  // Elevation tokens for layered shadows
  final List<BoxShadow> elevationLevel1;
  final List<BoxShadow> elevationLevel2;
  final List<BoxShadow> elevationLevel3;
  final List<BoxShadow> elevationLevel4;
  final List<BoxShadow> elevationLevel5;

  // Animation durations
  final Duration durationQuick;
  final Duration durationNormal;
  final Duration durationSlow;
  final Duration durationVerySlow;

  // Icon sizes for consistency
  final double iconSizeXs;
  final double iconSizeSm;
  final double iconSizeMd;
  final double iconSizeLg;
  final double iconSizeXl;
  final double iconSizeXxl;

  // Line heights for typography
  final double lineHeightTight;
  final double lineHeightNormal;
  final double lineHeightRelaxed;
  final double lineHeightLoose;

  // Opacity values
  final double opacityDisabled;
  final double opacityHover;
  final double opacityFocus;
  final double opacityPressed;
  final double opacityOverlay;
  final double opacitySubtle;
  final double opacity20;
  final double opacity30;
  final double opacity50;
  final double opacity80;
  final double opacity100;

  // Border width values
  final double borderWidthXs;
  final double borderWidthSm;
  final double borderWidthMd;
  final double borderWidthLg;

  // Alpha values for withAlpha() method (0-255)
  final int alpha10;
  final int alpha20;
  final int alpha30;
  final int alpha40;
  final int alpha50;
  final int alpha60;
  final int alpha70;
  final int alpha80;
  final int alpha90;

  const OmniDropDesignTokens({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.onInfo,
    required this.infoContainer,
    required this.onInfoContainer,
    required this.pending,
    required this.onPending,
    required this.pendingContainer,
    required this.onPendingContainer,
    required this.active,
    required this.onActive,
    required this.activeContainer,
    required this.onActiveContainer,
    required this.inactive,
    required this.onInactive,
    required this.inactiveContainer,
    required this.onInactiveContainer,
    required this.radiusXs,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.radiusFull,
    required this.space1,
    required this.space2,
    required this.space3,
    required this.space4,
    required this.space5,
    required this.space6,
    required this.space8,
    required this.space12,
    required this.elevationLevel1,
    required this.elevationLevel2,
    required this.elevationLevel3,
    required this.elevationLevel4,
    required this.elevationLevel5,
    required this.durationQuick,
    required this.durationNormal,
    required this.durationSlow,
    required this.durationVerySlow,
    required this.iconSizeXs,
    required this.iconSizeSm,
    required this.iconSizeMd,
    required this.iconSizeLg,
    required this.iconSizeXl,
    required this.iconSizeXxl,
    required this.lineHeightTight,
    required this.lineHeightNormal,
    required this.lineHeightRelaxed,
    required this.lineHeightLoose,
    required this.opacityDisabled,
    required this.opacityHover,
    required this.opacityFocus,
    required this.opacityPressed,
    required this.opacityOverlay,
    required this.opacitySubtle,
    required this.opacity20,
    required this.opacity30,
    required this.opacity50,
    required this.opacity80,
    required this.opacity100,
    required this.borderWidthXs,
    required this.borderWidthSm,
    required this.borderWidthMd,
    required this.borderWidthLg,
    required this.alpha10,
    required this.alpha20,
    required this.alpha30,
    required this.alpha40,
    required this.alpha50,
    required this.alpha60,
    required this.alpha70,
    required this.alpha80,
    required this.alpha90,
  });

  @override
  ThemeExtension<OmniDropDesignTokens> copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? onInfoContainer,
    Color? pending,
    Color? onPending,
    Color? pendingContainer,
    Color? onPendingContainer,
    Color? active,
    Color? onActive,
    Color? activeContainer,
    Color? onActiveContainer,
    Color? inactive,
    Color? onInactive,
    Color? inactiveContainer,
    Color? onInactiveContainer,
    double? radiusXs,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? radiusFull,
    double? space1,
    double? space2,
    double? space3,
    double? space4,
    double? space5,
    double? space6,
    double? space8,
    double? space12,
    List<BoxShadow>? elevationLevel1,
    List<BoxShadow>? elevationLevel2,
    List<BoxShadow>? elevationLevel3,
    List<BoxShadow>? elevationLevel4,
    List<BoxShadow>? elevationLevel5,
    Duration? durationQuick,
    Duration? durationNormal,
    Duration? durationSlow,
    Duration? durationVerySlow,
    double? iconSizeXs,
    double? iconSizeSm,
    double? iconSizeMd,
    double? iconSizeLg,
    double? iconSizeXl,
    double? iconSizeXxl,
    double? lineHeightTight,
    double? lineHeightNormal,
    double? lineHeightRelaxed,
    double? lineHeightLoose,
    double? opacityDisabled,
    double? opacityHover,
    double? opacityFocus,
    double? opacityPressed,
    double? opacityOverlay,
    double? opacitySubtle,
    double? opacity20,
    double? opacity30,
    double? opacity50,
    double? opacity80,
    double? opacity100,
    double? borderWidthXs,
    double? borderWidthSm,
    double? borderWidthMd,
    double? borderWidthLg,
    int? alpha10,
    int? alpha20,
    int? alpha30,
    int? alpha40,
    int? alpha50,
    int? alpha60,
    int? alpha70,
    int? alpha80,
    int? alpha90,
  }) {
    return OmniDropDesignTokens(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
      pending: pending ?? this.pending,
      onPending: onPending ?? this.onPending,
      pendingContainer: pendingContainer ?? this.pendingContainer,
      onPendingContainer: onPendingContainer ?? this.onPendingContainer,
      active: active ?? this.active,
      onActive: onActive ?? this.onActive,
      activeContainer: activeContainer ?? this.activeContainer,
      onActiveContainer: onActiveContainer ?? this.onActiveContainer,
      inactive: inactive ?? this.inactive,
      onInactive: onInactive ?? this.onInactive,
      inactiveContainer: inactiveContainer ?? this.inactiveContainer,
      onInactiveContainer: onInactiveContainer ?? this.onInactiveContainer,
      radiusXs: radiusXs ?? this.radiusXs,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusXl: radiusXl ?? this.radiusXl,
      radiusFull: radiusFull ?? this.radiusFull,
      space1: space1 ?? this.space1,
      space2: space2 ?? this.space2,
      space3: space3 ?? this.space3,
      space4: space4 ?? this.space4,
      space5: space5 ?? this.space5,
      space6: space6 ?? this.space6,
      space8: space8 ?? this.space8,
      space12: space12 ?? this.space12,
      elevationLevel1: elevationLevel1 ?? this.elevationLevel1,
      elevationLevel2: elevationLevel2 ?? this.elevationLevel2,
      elevationLevel3: elevationLevel3 ?? this.elevationLevel3,
      elevationLevel4: elevationLevel4 ?? this.elevationLevel4,
      elevationLevel5: elevationLevel5 ?? this.elevationLevel5,
      durationQuick: durationQuick ?? this.durationQuick,
      durationNormal: durationNormal ?? this.durationNormal,
      durationSlow: durationSlow ?? this.durationSlow,
      durationVerySlow: durationVerySlow ?? this.durationVerySlow,
      iconSizeXs: iconSizeXs ?? this.iconSizeXs,
      iconSizeSm: iconSizeSm ?? this.iconSizeSm,
      iconSizeMd: iconSizeMd ?? this.iconSizeMd,
      iconSizeLg: iconSizeLg ?? this.iconSizeLg,
      iconSizeXl: iconSizeXl ?? this.iconSizeXl,
      iconSizeXxl: iconSizeXxl ?? this.iconSizeXxl,
      lineHeightTight: lineHeightTight ?? this.lineHeightTight,
      lineHeightNormal: lineHeightNormal ?? this.lineHeightNormal,
      lineHeightRelaxed: lineHeightRelaxed ?? this.lineHeightRelaxed,
      lineHeightLoose: lineHeightLoose ?? this.lineHeightLoose,
      opacityDisabled: opacityDisabled ?? this.opacityDisabled,
      opacityHover: opacityHover ?? this.opacityHover,
      opacityFocus: opacityFocus ?? this.opacityFocus,
      opacityPressed: opacityPressed ?? this.opacityPressed,
      opacityOverlay: opacityOverlay ?? this.opacityOverlay,
      opacitySubtle: opacitySubtle ?? this.opacitySubtle,
      opacity20: opacity20 ?? this.opacity20,
      opacity30: opacity30 ?? this.opacity30,
      opacity50: opacity50 ?? this.opacity50,
      opacity80: opacity80 ?? this.opacity80,
      opacity100: opacity100 ?? this.opacity100,
      borderWidthXs: borderWidthXs ?? this.borderWidthXs,
      borderWidthSm: borderWidthSm ?? this.borderWidthSm,
      borderWidthMd: borderWidthMd ?? this.borderWidthMd,
      borderWidthLg: borderWidthLg ?? this.borderWidthLg,
      alpha10: alpha10 ?? this.alpha10,
      alpha20: alpha20 ?? this.alpha20,
      alpha30: alpha30 ?? this.alpha30,
      alpha40: alpha40 ?? this.alpha40,
      alpha50: alpha50 ?? this.alpha50,
      alpha60: alpha60 ?? this.alpha60,
      alpha70: alpha70 ?? this.alpha70,
      alpha80: alpha80 ?? this.alpha80,
      alpha90: alpha90 ?? this.alpha90,
    );
  }

  @override
  ThemeExtension<OmniDropDesignTokens> lerp(
    covariant ThemeExtension<OmniDropDesignTokens>? other,
    double t,
  ) {
    if (other is! OmniDropDesignTokens) {
      return this;
    }

    return OmniDropDesignTokens(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t)!,
      pending: Color.lerp(pending, other.pending, t)!,
      onPending: Color.lerp(onPending, other.onPending, t)!,
      pendingContainer: Color.lerp(
        pendingContainer,
        other.pendingContainer,
        t,
      )!,
      onPendingContainer: Color.lerp(
        onPendingContainer,
        other.onPendingContainer,
        t,
      )!,
      active: Color.lerp(active, other.active, t)!,
      onActive: Color.lerp(onActive, other.onActive, t)!,
      activeContainer: Color.lerp(activeContainer, other.activeContainer, t)!,
      onActiveContainer: Color.lerp(
        onActiveContainer,
        other.onActiveContainer,
        t,
      )!,
      inactive: Color.lerp(inactive, other.inactive, t)!,
      onInactive: Color.lerp(onInactive, other.onInactive, t)!,
      inactiveContainer: Color.lerp(
        inactiveContainer,
        other.inactiveContainer,
        t,
      )!,
      onInactiveContainer: Color.lerp(
        onInactiveContainer,
        other.onInactiveContainer,
        t,
      )!,
      radiusXs: lerpDouble(radiusXs, other.radiusXs, t),
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t),
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t),
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t),
      radiusXl: lerpDouble(radiusXl, other.radiusXl, t),
      radiusFull: lerpDouble(radiusFull, other.radiusFull, t),
      space1: lerpDouble(space1, other.space1, t),
      space2: lerpDouble(space2, other.space2, t),
      space3: lerpDouble(space3, other.space3, t),
      space4: lerpDouble(space4, other.space4, t),
      space5: lerpDouble(space5, other.space5, t),
      space6: lerpDouble(space6, other.space6, t),
      space8: lerpDouble(space8, other.space8, t),
      space12: lerpDouble(space12, other.space12, t),
      elevationLevel1: t < 0.5 ? elevationLevel1 : other.elevationLevel1,
      elevationLevel2: t < 0.5 ? elevationLevel2 : other.elevationLevel2,
      elevationLevel3: t < 0.5 ? elevationLevel3 : other.elevationLevel3,
      elevationLevel4: t < 0.5 ? elevationLevel4 : other.elevationLevel4,
      elevationLevel5: t < 0.5 ? elevationLevel5 : other.elevationLevel5,
      durationQuick: t < 0.5 ? durationQuick : other.durationQuick,
      durationNormal: t < 0.5 ? durationNormal : other.durationNormal,
      durationSlow: t < 0.5 ? durationSlow : other.durationSlow,
      durationVerySlow: t < 0.5 ? durationVerySlow : other.durationVerySlow,
      iconSizeXs: lerpDouble(iconSizeXs, other.iconSizeXs, t),
      iconSizeSm: lerpDouble(iconSizeSm, other.iconSizeSm, t),
      iconSizeMd: lerpDouble(iconSizeMd, other.iconSizeMd, t),
      iconSizeLg: lerpDouble(iconSizeLg, other.iconSizeLg, t),
      iconSizeXl: lerpDouble(iconSizeXl, other.iconSizeXl, t),
      iconSizeXxl: lerpDouble(iconSizeXxl, other.iconSizeXxl, t),
      lineHeightTight: lerpDouble(lineHeightTight, other.lineHeightTight, t),
      lineHeightNormal: lerpDouble(lineHeightNormal, other.lineHeightNormal, t),
      lineHeightRelaxed: lerpDouble(
        lineHeightRelaxed,
        other.lineHeightRelaxed,
        t,
      ),
      lineHeightLoose: lerpDouble(lineHeightLoose, other.lineHeightLoose, t),
      opacityDisabled: lerpDouble(opacityDisabled, other.opacityDisabled, t),
      opacityHover: lerpDouble(opacityHover, other.opacityHover, t),
      opacityFocus: lerpDouble(opacityFocus, other.opacityFocus, t),
      opacityPressed: lerpDouble(opacityPressed, other.opacityPressed, t),
      opacityOverlay: lerpDouble(opacityOverlay, other.opacityOverlay, t),
      opacitySubtle: lerpDouble(opacitySubtle, other.opacitySubtle, t),
      opacity20: lerpDouble(opacity20, other.opacity20, t),
      opacity30: lerpDouble(opacity30, other.opacity30, t),
      opacity50: lerpDouble(opacity50, other.opacity50, t),
      opacity80: lerpDouble(opacity80, other.opacity80, t),
      opacity100: lerpDouble(opacity100, other.opacity100, t),
      borderWidthXs: lerpDouble(borderWidthXs, other.borderWidthXs, t),
      borderWidthSm: lerpDouble(borderWidthSm, other.borderWidthSm, t),
      borderWidthMd: lerpDouble(borderWidthMd, other.borderWidthMd, t),
      borderWidthLg: lerpDouble(borderWidthLg, other.borderWidthLg, t),
      alpha10: lerpInt(alpha10, other.alpha10, t),
      alpha20: lerpInt(alpha20, other.alpha20, t),
      alpha30: lerpInt(alpha30, other.alpha30, t),
      alpha40: lerpInt(alpha40, other.alpha40, t),
      alpha50: lerpInt(alpha50, other.alpha50, t),
      alpha60: lerpInt(alpha60, other.alpha60, t),
      alpha70: lerpInt(alpha70, other.alpha70, t),
      alpha80: lerpInt(alpha80, other.alpha80, t),
      alpha90: lerpInt(alpha90, other.alpha90, t),
    );
  }

  static double lerpDouble(double a, double b, double t) {
    return a + (b - a) * t;
  }

  static int lerpInt(int a, int b, double t) {
    return (a + (b - a) * t).round();
  }
}

/// Modern theme configuration for Photo Jam app
class ModernPhotoJamTheme {
  // Private constructor to prevent instantiation
  ModernPhotoJamTheme._();

  /// Get the light theme with all modern configurations
  static ThemeData getLightTheme() {
    // Define the color scheme with improved contrast
    final colorScheme = ColorScheme.light(
      // Primary - Blue (main brand color)
      primary: _OmniDropColors.appBlue,
      onPrimary: _OmniDropColors.appWhite,
      primaryContainer: _OmniDropColors.appLightBlue.withValues(alpha: 0.2),
      onPrimaryContainer: _OmniDropColors.appBlue,

      // Secondary - Updated to match brighter yellow from brand
      secondary: _OmniDropColors.appYellow, // Bright yellow from brand
      onSecondary: _OmniDropColors.appBlackGrey,
      secondaryContainer: _OmniDropColors.appLightYellow,
      onSecondaryContainer: _OmniDropColors.appBlackGrey,

      // Tertiary - Red
      tertiary: _OmniDropColors.appRed,
      onTertiary: _OmniDropColors.appWhite,
      tertiaryContainer: _OmniDropColors.appLightRed.withValues(alpha: 0.2),
      onTertiaryContainer: _OmniDropColors.appRed,

      // Error
      error: _OmniDropColors.appError,
      onError: _OmniDropColors.appWhite,
      errorContainer: _OmniDropColors.appLightRed.withValues(alpha: 0.15),
      onErrorContainer: _OmniDropColors.appError,

      // Surfaces
      surface: _OmniDropColors.appWhite,
      onSurface: _OmniDropColors.appBlackGrey,
      surfaceContainerHighest: _OmniDropColors.appGrey10,
      surfaceContainerHigh: _OmniDropColors.appGrey20.withValues(alpha: 0.5),
      surfaceContainerLowest: _OmniDropColors.appWhite,

      // Variants
      onSurfaceVariant: _OmniDropColors.appGrey70,
      outline: _OmniDropColors.appGrey40,
      outlineVariant: _OmniDropColors.appGrey20,

      // Others
      shadow: _OmniDropColors.appBlack,
      scrim: _OmniDropColors.appBlack,
    );

    // Create design tokens
    final designTokens = OmniDropDesignTokens(
      // Semantic colors
      success: _OmniDropColors.appSuccess,
      onSuccess: _OmniDropColors.appWhite,
      successContainer: _OmniDropColors.appSuccess.withValues(alpha: 0.15),
      onSuccessContainer: _OmniDropColors.appSuccess,
      warning: _OmniDropColors.appYellow, // Bright yellow from brand
      onWarning: _OmniDropColors.appBlackGrey,
      warningContainer: _OmniDropColors.appLightYellow,
      onWarningContainer: _OmniDropColors.appBlackGrey,
      info: _OmniDropColors.appInfo,
      onInfo: _OmniDropColors.appWhite,
      infoContainer: _OmniDropColors.appInfo.withValues(alpha: 0.15),
      onInfoContainer: _OmniDropColors.appInfo,

      // Status colors for admin features
      pending: const Color(0xFF9C27B0), // Purple
      onPending: _OmniDropColors.appWhite,
      pendingContainer: const Color(0xFF9C27B0).withValues(alpha: 0.15),
      onPendingContainer: const Color(0xFF9C27B0),
      active: const Color(0xFF2196F3), // Blue
      onActive: _OmniDropColors.appWhite,
      activeContainer: const Color(0xFF2196F3).withValues(alpha: 0.15),
      onActiveContainer: const Color(0xFF2196F3),
      inactive: const Color(0xFF757575), // Grey
      onInactive: _OmniDropColors.appWhite,
      inactiveContainer: const Color(0xFF757575).withValues(alpha: 0.15),
      onInactiveContainer: const Color(0xFF757575),

      // Modern corner radius system (less blocky)
      radiusXs: 4.0,
      radiusSm: 8.0,
      radiusMd: 12.0,
      radiusLg: 16.0,
      radiusXl: 24.0,
      radiusFull: 9999.0,

      // Spacing system
      space1: 4.0,
      space2: 8.0,
      space3: 12.0,
      space4: 16.0,
      space5: 20.0,
      space6: 24.0,
      space8: 32.0,
      space12: 48.0,

      // Modern layered shadows
      elevationLevel1: [
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.04),
          blurRadius: 1,
          offset: const Offset(0, 1),
        ),
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.06),
          blurRadius: 2,
          offset: const Offset(0, 1),
        ),
      ],
      elevationLevel2: [
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.04),
          blurRadius: 2,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.08),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
      elevationLevel3: [
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.06),
          blurRadius: 4,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.1),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
      elevationLevel4: [
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.08),
          blurRadius: 8,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.12),
          blurRadius: 16,
          offset: const Offset(0, 8),
        ),
      ],
      elevationLevel5: [
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.1),
          blurRadius: 16,
          offset: const Offset(0, 12),
        ),
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.14),
          blurRadius: 24,
          offset: const Offset(0, 16),
        ),
      ],

      // Animation durations
      durationQuick: const Duration(milliseconds: 200),
      durationNormal: const Duration(milliseconds: 300),
      durationSlow: const Duration(milliseconds: 500),
      durationVerySlow: const Duration(milliseconds: 800),

      // Icon sizes
      iconSizeXs: 12.0,
      iconSizeSm: 16.0,
      iconSizeMd: 24.0,
      iconSizeLg: 32.0,
      iconSizeXl: 48.0,
      iconSizeXxl: 64.0,

      // Line heights
      lineHeightTight: 1.2,
      lineHeightNormal: 1.5,
      lineHeightRelaxed: 1.75,
      lineHeightLoose: 2.0,

      // Opacity values
      opacityDisabled: 0.38,
      opacityHover: 0.08,
      opacityFocus: 0.12,
      opacityPressed: 0.16,
      opacityOverlay: 0.7,
      opacitySubtle: 0.05,
      opacity20: 0.2,
      opacity30: 0.3,
      opacity50: 0.5,
      opacity80: 0.8,
      opacity100: 1.0,

      // Border width values
      borderWidthXs: 0.5,
      borderWidthSm: 1.0,
      borderWidthMd: 1.5,
      borderWidthLg: 2.0,

      alpha10: 26, // ~10% opacity
      alpha20: 51, // ~20% opacity
      alpha30: 77, // ~30% opacity
      alpha40: 102, // ~40% opacity
      alpha50: 128, // 50% opacity
      alpha60: 153, // ~60% opacity
      alpha70: 179, // ~70% opacity
      alpha80: 204, // ~80% opacity
      alpha90: 230, // ~90% opacity
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Inter',
      colorScheme: colorScheme,

      // Typography with proper Material 3 text theme
      textTheme: Typography.material2021().black.copyWith(
        displayLarge: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 36,
          letterSpacing: -0.5,
        ),
        displayMedium: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 30,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        displaySmall: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        headlineLarge: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 22,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        headlineMedium: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        headlineSmall: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        titleLarge: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        titleMedium: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        titleSmall: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        bodyLarge: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.5,
        ),
        bodyMedium: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.5,
        ),
        bodySmall: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.5,
        ),
        labelLarge: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.5,
        ),
        labelMedium: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.5,
        ),
        labelSmall: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.5,
        ),
      ),

      // Card theme with modern styling
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: colorScheme.outlineVariant, width: 1),
        ),
        color: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),

      // Modern button themes
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size(64, 44)),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          elevation: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) return 0;
            if (states.contains(WidgetState.hovered)) return 2;
            return 0;
          }),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size(64, 44)),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          side: WidgetStateProperty.resolveWith((states) {
            final color = states.contains(WidgetState.pressed)
                ? colorScheme.primary
                : colorScheme.outline;
            return BorderSide(color: color, width: 1);
          }),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size(64, 36)),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorScheme.onSurface.withValues(alpha: 0.12);
            }
            return colorScheme.secondaryContainer;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorScheme.onSurface.withValues(alpha: 0.38);
            }
            return colorScheme.onSecondaryContainer;
          }),
          minimumSize: WidgetStateProperty.all(const Size(64, 44)),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          elevation: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) return 0;
            if (states.contains(WidgetState.hovered)) return 3;
            if (states.contains(WidgetState.focused)) return 1;
            if (states.contains(WidgetState.disabled)) return 0;
            return 1;
          }),
        ),
      ),

      // Icon button theme
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          padding: WidgetStateProperty.all(const EdgeInsets.all(8)),
          minimumSize: WidgetStateProperty.all(const Size(40, 40)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),

      // Dialog theme - ensures opaque backgrounds
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 8,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black26,
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
      ),

      // App bar theme
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colorScheme
              .onPrimary, // Use onPrimary for titles to work with primary background
        ),
      ),

      // Navigation bar theme
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        surfaceTintColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),

      // Snackbar theme
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: TextStyle(
          fontFamily: 'Inter',
          color: colorScheme.onInverseSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),

      // Chip theme
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHighest,
        selectedColor: colorScheme.secondaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: BorderSide.none,
        labelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),

      // List tile theme
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        tileColor: Colors.transparent,
        selectedTileColor: colorScheme.primaryContainer.withValues(alpha: 0.5),
      ),

      // Expansion tile theme
      expansionTileTheme: ExpansionTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // Date picker theme - fixes transparency issues
      datePickerTheme: DatePickerThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: colorScheme.primary,
        headerForegroundColor: colorScheme.onPrimary,
        dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return null;
        }),
        dayForegroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }
          if (states.contains(WidgetState.disabled)) {
            return colorScheme.onSurface.withValues(alpha: 0.38);
          }
          return colorScheme.onSurface;
        }),
        yearBackgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return null;
        }),
        yearForegroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }
          if (states.contains(WidgetState.disabled)) {
            return colorScheme.onSurface.withValues(alpha: 0.38);
          }
          return colorScheme.onSurface;
        }),
        todayBackgroundColor: WidgetStateProperty.all(Colors.transparent),
        todayForegroundColor: WidgetStateProperty.all(colorScheme.primary),
        todayBorder: BorderSide(color: colorScheme.primary, width: 1),
      ),

      // Time picker theme - fixes transparency issues
      timePickerTheme: TimePickerThemeData(
        backgroundColor: colorScheme.surface,
        dayPeriodColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.surfaceContainerHighest;
        }),
        dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }
          return colorScheme.onSurface;
        }),
        dialBackgroundColor: colorScheme.surfaceContainerHighest,
        dialHandColor: colorScheme.primary,
        dialTextColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }
          return colorScheme.onSurface;
        }),
        hourMinuteColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.surfaceContainerHighest;
        }),
        hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }
          return colorScheme.onSurface;
        }),
        entryModeIconColor: colorScheme.onSurface,
        helpTextStyle: TextStyle(
          fontFamily: 'Inter',
          color: colorScheme.onSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // Extensions
      extensions: [designTokens],
    );
  }

  /// Get the dark theme (placeholder for future implementation)
  static ThemeData getDarkTheme() {
    // For now, return the light theme
    // TODO: Implement proper dark theme when required
    return getLightTheme();
  }
}

/// Extension methods for easy access to design tokens
extension OmniDropThemeExtension on BuildContext {
  OmniDropDesignTokens get tokens {
    final tokens = Theme.of(this).extension<OmniDropDesignTokens>();
    assert(tokens != null, 'OmniDropDesignTokens not found in theme');
    return tokens!;
  }

  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
}
