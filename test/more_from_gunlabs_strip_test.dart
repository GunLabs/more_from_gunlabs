import 'package:flutter/cupertino.dart';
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

  testWidgets('shows title + every sibling card for GPlay host', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MoreFromGunLabsStrip(
            hostId: GunLabsAppId.gplay,
            style: style,
            title: 'More from GunLabs',
            openLabel: '打开',
            viewInStoreLabel: '在 App Store 查看',
            launcher: MoreAppsLauncher(
              canLaunchUrlFn: (_) async => false,
              launchUrlFn: (uri, {LaunchMode? mode}) async => true,
            ),
          ),
        ),
      ),
    );
    expect(find.text('More from GunLabs'), findsOneWidget);
    expect(find.text('GFocus'), findsOneWidget);
    expect(find.text('GBalance'), findsOneWidget);
    expect(find.text('GMemor'), findsOneWidget);
    expect(find.text('GFeed'), findsOneWidget);
    expect(find.text('GPlay'), findsNothing);
    expect(find.byType(SingleChildScrollView), findsWidgets);
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('filter→0 hides entire section including title', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MoreFromGunLabsStrip.debugEmpty(
            style: style,
            title: 'More from GunLabs',
            openLabel: '打开',
            viewInStoreLabel: '在 App Store 查看',
          ),
        ),
      ),
    );
    expect(find.text('More from GunLabs'), findsNothing);
    expect(tester.getSize(find.byType(MoreFromGunLabsStrip)).height, 0);
  });

  testWidgets('CTA is 在 App Store 查看 when not installed', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MoreFromGunLabsStrip(
            hostId: GunLabsAppId.gplay,
            style: style,
            title: 'More from GunLabs',
            openLabel: '打开',
            viewInStoreLabel: '在 App Store 查看',
            launcher: MoreAppsLauncher(
              canLaunchUrlFn: (_) async => false,
              launchUrlFn: (uri, {LaunchMode? mode}) async => true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('在 App Store 查看'), findsNWidgets(4));
    expect(find.text('打开'), findsNothing);
  });

  testWidgets('card rhythm, clip, compact CTA, and layered default text', (
    tester,
  ) async {
    await _pumpStrip(tester, style: style);
    await tester.pumpAndSettle();

    final card = find.byType(MoreFromGunLabsCard).first;
    final image = find.descendant(of: card, matching: find.byType(Image));
    final name = find.descendant(of: card, matching: find.text('GFocus'));
    final tagline = find.descendant(
      of: card,
      matching: find.text('Efficient time management'),
    );
    expect(
      tester.getTopLeft(image).dx - tester.getTopLeft(card).dx,
      closeTo(12, 0.5),
    );
    expect(_gap(tester, image, name), inInclusiveRange(6, 8));
    expect(_gap(tester, name, tagline), inInclusiveRange(2, 4));

    final cta = find.descendant(
      of: card,
      matching: find.byIcon(Icons.chevron_right_rounded),
    );
    expect(cta, findsOneWidget);
    expect(
      find.descendant(of: card, matching: find.byType(TextButton)),
      findsNothing,
    );
    final icon = tester.widget<Icon>(cta);
    expect(icon.size, 16);
    expect(icon.color, style.ctaColor);
    final ctaText = find.descendant(
      of: card,
      matching: find.text('在 App Store 查看'),
    );
    expect(_gap(tester, tagline, ctaText), inInclusiveRange(8, 10));

    final clip = tester.widget<ClipRRect>(
      find.ancestor(of: image, matching: find.byType(ClipRRect)).first,
    );
    final radius = (clip.borderRadius as BorderRadius).topLeft.x;
    expect(radius, closeTo(tester.getSize(image).width * 0.22, 0.05));
    expect(
      find.descendant(of: card, matching: find.byType(CircleAvatar)),
      findsNothing,
    );

    final titleStyle = tester
        .widget<Text>(find.text('More from GunLabs'))
        .style!;
    final nameStyle = tester.widget<Text>(name).style!;
    final taglineStyle = tester.widget<Text>(tagline).style!;
    final ctaStyle = tester.widget<Text>(ctaText).style!;
    expect(titleStyle.fontSize!, lessThan(nameStyle.fontSize!));
    expect(nameStyle.fontWeight, FontWeight.w600);
    expect(taglineStyle.fontSize!, lessThan(nameStyle.fontSize!));
    expect(titleStyle.color, style.titleColor);
    expect(taglineStyle.color, style.taglineColor);
    expect(ctaStyle.color, style.ctaColor);
  });

  testWidgets('injected text styles and icon radius override defaults', (
    tester,
  ) async {
    const custom = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
      titleTextStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w400),
      nameTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Color(0xFF00FF00),
      ),
      taglineTextStyle: TextStyle(fontSize: 10),
      ctaTextStyle: TextStyle(fontSize: 9, color: Color(0xFFFF0000)),
      iconBorderRadius: 4,
    );
    await _pumpStrip(tester, style: custom);

    expect(
      tester.widget<Text>(find.text('More from GunLabs')).style!.fontSize,
      11,
    );
    expect(tester.widget<Text>(find.text('GFocus')).style!.fontSize, 20);
    expect(
      tester.widget<Text>(find.text('GFocus')).style!.color,
      const Color(0xFF00FF00),
    );
    expect(
      tester
          .widget<Text>(find.text('Efficient time management'))
          .style!
          .fontSize,
      10,
    );
    final card = find.byType(MoreFromGunLabsCard).first;
    final ctaText = find.descendant(
      of: card,
      matching: find.text('在 App Store 查看'),
    );
    final ctaStyle = tester.widget<Text>(ctaText).style!;
    expect(ctaStyle.fontSize, 9);
    expect(ctaStyle.color, const Color(0xFFFF0000));
    expect(
      find.descendant(
        of: card,
        matching: find.byIcon(Icons.chevron_right_rounded),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.byType(TextButton)),
      findsNothing,
    );
    final image = find.descendant(
      of: find.byType(MoreFromGunLabsCard).first,
      matching: find.byType(Image),
    );
    final clip = tester.widget<ClipRRect>(
      find.ancestor(of: image, matching: find.byType(ClipRRect)).first,
    );
    expect((clip.borderRadius as BorderRadius).topLeft.x, 4);
  });

  testWidgets('zh locale shows Chinese taglines', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        supportedLocales: const [Locale('zh'), Locale('en')],
        localizationsDelegates: const [
          _AnyMaterialLocalizationsDelegate(),
          _AnyCupertinoLocalizationsDelegate(),
          DefaultWidgetsLocalizations.delegate,
        ],
        home: Scaffold(
          body: MoreFromGunLabsStrip(
            hostId: GunLabsAppId.gplay,
            style: style,
            title: '更多作品',
            openLabel: '打开',
            viewInStoreLabel: '在 App Store 查看',
            launcher: _launcher,
          ),
        ),
      ),
    );
    expect(find.text('高效时间管理'), findsOneWidget);
    expect(find.text('个人记账助手'), findsOneWidget);
    expect(find.text('笔记与知识库'), findsOneWidget);
    expect(find.text('Efficient time management'), findsNothing);
  });

  testWidgets('scrollPadding is applied to the horizontal scroller', (
    tester,
  ) async {
    const padded = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
      scrollPadding: EdgeInsets.only(right: 16),
    );
    await _pumpStrip(tester, style: padded);
    final scroller = tester.widget<SingleChildScrollView>(
      find
          .descendant(
            of: find.byType(MoreFromGunLabsStrip),
            matching: find.byType(SingleChildScrollView),
          )
          .first,
    );
    expect(scroller.padding, const EdgeInsets.only(right: 16));
  });

  testWidgets('custom card rhythm and resting border come from style', (
    tester,
  ) async {
    const custom = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
      cardPadding: EdgeInsets.all(20),
      iconNameGap: 20,
      nameTaglineGap: 16,
      taglineCtaGap: 18,
      ctaChevronGap: 10,
      cardBorderColor: Color(0xFF123456),
    );
    await _pumpStrip(tester, style: custom);
    await tester.pumpAndSettle();

    final card = find.byType(MoreFromGunLabsCard).first;
    final image = find.descendant(of: card, matching: find.byType(Image));
    final name = find.descendant(of: card, matching: find.text('GFocus'));
    final tagline = find.descendant(
      of: card,
      matching: find.text('Efficient time management'),
    );
    final ctaText = find.descendant(
      of: card,
      matching: find.text('在 App Store 查看'),
    );
    final chevron = find.descendant(
      of: card,
      matching: find.byIcon(Icons.chevron_right_rounded),
    );
    expect(
      tester.getTopLeft(image).dx - tester.getTopLeft(card).dx,
      closeTo(20, 0.5),
    );
    expect(_gap(tester, image, name), inInclusiveRange(19, 21));
    expect(_gap(tester, name, tagline), inInclusiveRange(15, 17));
    expect(_gap(tester, tagline, ctaText), inInclusiveRange(17, 19));
    expect(
      tester.getTopLeft(chevron).dx - tester.getTopRight(ctaText).dx,
      closeTo(10, 1),
    );

    final animated = tester.widget<AnimatedContainer>(
      find.descendant(of: card, matching: find.byType(AnimatedContainer)).first,
    );
    final decoration = animated.decoration! as BoxDecoration;
    final border = decoration.border! as Border;
    expect(border.top.width, 1);
    expect(border.top.color, const Color(0xFF123456));
    expect(decoration.boxShadow, isNull);
  });

  testWidgets('directional padding with a resting border lays out', (
    tester,
  ) async {
    const custom = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
      cardPadding: EdgeInsetsDirectional.all(20),
      cardBorderColor: Color(0xFF123456),
    );
    await _pumpStrip(tester, style: custom);
    await tester.pumpAndSettle();

    final card = find.byType(MoreFromGunLabsCard).first;
    final image = find.descendant(of: card, matching: find.byType(Image));
    expect(
      tester.getTopLeft(image).dx - tester.getTopLeft(card).dx,
      closeTo(20, 0.5),
    );
  });

  testWidgets('showTitle false omits the title and its 8px gap', (
    tester,
  ) async {
    const hidden = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
      showTitle: false,
    );
    await _pumpStrip(tester, style: hidden);
    expect(find.text('More from GunLabs'), findsNothing);
    final boxes = tester.widgetList<SizedBox>(
      find.descendant(
        of: find.byType(MoreFromGunLabsStrip),
        matching: find.byType(SizedBox),
      ),
    );
    expect(boxes.where((box) => box.height == 8), isEmpty);
  });

  testWidgets('narrow cards that fit do not scroll', (tester) async {
    await tester.binding.setSurfaceSize(const Size(600, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const fourNarrow = MoreFromGunLabsStyle(
      cardBackground: Color(0xFF222222),
      titleColor: Color(0xFFFFFFFF),
      taglineColor: Color(0xFFAAAAAA),
      ctaColor: Color(0xFF6EA8FE),
      cardRadius: 12,
      cardWidthNarrow: 140,
    );
    await _pumpStrip(tester, style: fourNarrow);
    final scroller = tester.widget<SingleChildScrollView>(
      find
          .descendant(
            of: find.byType(MoreFromGunLabsStrip),
            matching: find.byType(SingleChildScrollView),
          )
          .first,
    );
    expect(scroller.physics, isA<NeverScrollableScrollPhysics>());
    expect(
      tester.getSize(find.byType(MoreFromGunLabsCard).first).width,
      closeTo(140, 0.5),
    );
  });

  testWidgets('narrow cards wider than the viewport still scroll', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await _pumpStrip(tester, style: style);
    final scroller = tester.widget<SingleChildScrollView>(
      find
          .descendant(
            of: find.byType(MoreFromGunLabsStrip),
            matching: find.byType(SingleChildScrollView),
          )
          .first,
    );
    expect(scroller.physics, isNull);
  });
}

double _gap(WidgetTester tester, Finder above, Finder below) =>
    tester.getTopLeft(below).dy - tester.getBottomLeft(above).dy;

final _launcher = MoreAppsLauncher(
  canLaunchUrlFn: _never,
  launchUrlFn: _launch,
);

Future<bool> _never(Uri uri) async => false;

Future<bool> _launch(Uri uri, {LaunchMode? mode}) async => true;

Future<void> _pumpStrip(
  WidgetTester tester, {
  required MoreFromGunLabsStyle style,
}) {
  return tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: MoreFromGunLabsStrip(
          hostId: GunLabsAppId.gplay,
          style: style,
          title: 'More from GunLabs',
          openLabel: '打开',
          viewInStoreLabel: '在 App Store 查看',
          launcher: _launcher,
        ),
      ),
    ),
  );
}

class _AnyMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _AnyMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      DefaultMaterialLocalizations.load(locale);

  @override
  bool shouldReload(_AnyMaterialLocalizationsDelegate old) => false;
}

class _AnyCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _AnyCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      DefaultCupertinoLocalizations.load(locale);

  @override
  bool shouldReload(_AnyCupertinoLocalizationsDelegate old) => false;
}
