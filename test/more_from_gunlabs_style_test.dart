import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:more_from_gunlabs/more_from_gunlabs.dart';

void main() {
  test('spacing defaults match the current card', () {
    const style = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
    );
    expect(style.showTitle, isTrue);
    expect(
      style.cardPadding,
      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
    expect(style.iconNameGap, 7);
    expect(style.nameTaglineGap, 3);
    expect(style.taglineCtaGap, 9);
    expect(style.ctaChevronGap, 2);
    expect(style.cardBorderColor, isNull);
  });
}
