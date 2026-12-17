import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:more_from_gunlabs/more_from_gunlabs.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  const style = MoreFromGunLabsStyle(
    cardBackground: Color(0xFF222222),
    titleColor: Color(0xFFFFFFFF),
    taglineColor: Color(0xFFAAAAAA),
    ctaColor: Color(0xFF6EA8FE),
    cardRadius: 12,
  );

  testWidgets('idle card has no hover decoration', (tester) async {
    await _pumpCard(tester, style: style);

    final decoration = _decoration(tester);
    expect(decoration.color, style.cardBackground);
    expect(decoration.border, isNull);
    expect(decoration.boxShadow, isNull);

    await tester.tap(find.byType(MoreFromGunLabsCard));
    await tester.pump();
    expect(_decoration(tester).color, style.cardBackground);
    expect(_decoration(tester).border, isNull);
  });

  testWidgets('mouse enter paints overlay and exit clears it', (tester) async {
    await _pumpCard(tester, style: style);
    final card = find.byType(MoreFromGunLabsCard);
    final animated = tester.widget<AnimatedContainer>(
      find.descendant(of: card, matching: find.byType(AnimatedContainer)),
    );
    expect(animated.duration, const Duration(milliseconds: 140));
    expect(animated.curve, Curves.easeOut);

    final ink = tester.widget<InkWell>(
      find.descendant(of: card, matching: find.byType(InkWell)).first,
    );
    expect(ink.hoverColor, Colors.transparent);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: tester.getCenter(card));
    addTearDown(gesture.removePointer);
    await tester.pump();

    final hovered = Color.alphaBlend(
      style.titleColor.withValues(alpha: 0.07),
      style.cardBackground,
    );
    expect(_decoration(tester).color, hovered);
    expect(_decoration(tester).border, isNull);
    expect(_decoration(tester).boxShadow, isNull);

    await gesture.moveTo(const Offset(790, 590));
    await tester.pump();
    expect(_decoration(tester).color, style.cardBackground);
    expect(_decoration(tester).border, isNull);
  });

  testWidgets('style overlay, border, and duration apply on enter', (
    tester,
  ) async {
    const custom = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
      hoverDuration: Duration(milliseconds: 120),
      hoverOverlay: Color(0x12FFFFFF),
      hoverBorderColor: Color(0x1FFFFFFF),
    );
    await _pumpCard(tester, style: custom);
    expect(
      tester.widget<AnimatedContainer>(find.byType(AnimatedContainer)).duration,
      const Duration(milliseconds: 120),
    );
    expect(_decoration(tester).color, custom.cardBackground);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(
      location: tester.getCenter(find.byType(MoreFromGunLabsCard)),
    );
    addTearDown(gesture.removePointer);
    await tester.pump();

    final decoration = _decoration(tester);
    expect(
      decoration.color,
      Color.alphaBlend(custom.hoverOverlay!, custom.cardBackground),
    );
    expect(
      decoration.border,
      Border.all(color: custom.hoverBorderColor!, width: 1),
    );
    expect(decoration.boxShadow, isNull);
  });
}

BoxDecoration _decoration(WidgetTester tester) {
  final animated = tester.widget<AnimatedContainer>(
    find.byType(AnimatedContainer),
  );
  return animated.decoration! as BoxDecoration;
}

final _launcher = MoreAppsLauncher(
  canLaunchUrlFn: (_) async => false,
  launchUrlFn: (uri, {LaunchMode? mode}) async => true,
);

Future<void> _pumpCard(
  WidgetTester tester, {
  required MoreFromGunLabsStyle style,
}) {
  return tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: MoreFromGunLabsCard(
          entry: GunLabsAppCatalog.all.first,
          style: style,
          width: 160,
          iconSize: 42,
          openLabel: '打开',
          viewInStoreLabel: '在 App Store 查看',
          launcher: _launcher,
        ),
      ),
    ),
  );
}
