import 'package:flutter/material.dart';

@immutable
class MoreFromGunLabsStyle {
  const MoreFromGunLabsStyle({
    required this.cardBackground,
    required this.titleColor,
    required this.taglineColor,
    required this.ctaColor,
    required this.cardRadius,
    this.cardWidthNarrow = 160,
    this.cardWidthWide = 200,
    this.iconSizeNarrow = 42,
    this.iconSizeWide = 52,
    this.gap = 10,
    this.cardPadding = const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    this.iconNameGap = 7,
    this.nameTaglineGap = 3,
    this.taglineCtaGap = 9,
    this.ctaChevronGap = 2,
    this.showTitle = true,
    this.cardBorderColor,
    this.titleTextStyle,
    this.nameTextStyle,
    this.taglineTextStyle,
    this.ctaTextStyle,
    this.iconBorderRadius,
    this.hoverDuration,
    this.hoverOverlay,
    this.hoverBorderColor,
    this.scrollPadding = EdgeInsets.zero,
  });

  final Color cardBackground;
  final Color titleColor;
  final Color taglineColor;
  final Color ctaColor;
  final double cardRadius;
  final double cardWidthNarrow;
  final double cardWidthWide;
  final double iconSizeNarrow;
  final double iconSizeWide;
  final double gap;
  final EdgeInsetsGeometry cardPadding;
  final double iconNameGap;
  final double nameTaglineGap;
  final double taglineCtaGap;
  final double ctaChevronGap;
  final bool showTitle;

  /// null：不画静止描边。
  final Color? cardBorderColor;

  final TextStyle? titleTextStyle;
  final TextStyle? nameTextStyle;
  final TextStyle? taglineTextStyle;
  final TextStyle? ctaTextStyle;
  final double? iconBorderRadius;

  /// null → 140ms。
  final Duration? hoverDuration;

  /// null → [titleColor] @ 7%。
  final Color? hoverOverlay;

  /// null：hover 不改边框。
  final Color? hoverBorderColor;

  final EdgeInsetsGeometry scrollPadding;

  TextStyle resolveTitle() => _layered(
    titleTextStyle,
    const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, height: 1.25),
    titleColor,
  );

  TextStyle resolveName() => _layered(
    nameTextStyle,
    const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, height: 1.2),
    titleColor,
  );

  TextStyle resolveTagline() => _layered(
    taglineTextStyle,
    const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, height: 1.25),
    taglineColor,
  );

  TextStyle resolveCta() => _layered(
    ctaTextStyle,
    const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, height: 1.2),
    ctaColor,
  );

  double iconRadiusFor(double iconSize) => iconBorderRadius ?? iconSize * 0.22;

  static TextStyle _layered(
    TextStyle? override,
    TextStyle fallback,
    Color color,
  ) {
    final base = override ?? fallback;
    return base.copyWith(color: base.color ?? color);
  }

  double widthFor({required bool wide}) =>
      (wide ? cardWidthWide : cardWidthNarrow).clamp(
        wide ? 180 : 140,
        wide ? 220 : 180,
      );

  double iconSizeFor({required bool wide}) =>
      (wide ? iconSizeWide : iconSizeNarrow).clamp(
        wide ? 48 : 40,
        wide ? 56 : 44,
      );
}
