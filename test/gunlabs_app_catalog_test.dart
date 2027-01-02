import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:more_from_gunlabs/more_from_gunlabs.dart';

void main() {
  test('forHost excludes host and returns every other app', () {
    final gplayOthers = GunLabsAppCatalog.forHost(GunLabsAppId.gplay);
    expect(gplayOthers.map((e) => e.id), [
      GunLabsAppId.gfocus,
      GunLabsAppId.gbalance,
      GunLabsAppId.gmemor,
      GunLabsAppId.gfeed,
    ]);
    expect(gplayOthers.any((e) => e.id == GunLabsAppId.gplay), isFalse);
  });

  test('catalog never includes GTools / website / unlisted ids', () {
    final ids = GunLabsAppCatalog.all.map((e) => e.id).toSet();
    expect(ids, {
      GunLabsAppId.gplay,
      GunLabsAppId.gfocus,
      GunLabsAppId.gbalance,
      GunLabsAppId.gmemor,
      GunLabsAppId.gfeed,
    });
    expect(GunLabsAppCatalog.all.length, 5);
  });

  test(
    'zh taglines are Chinese; en and other locales keep catalog English',
    () {
      const zh = Locale('zh');
      const en = Locale('en');
      const fr = Locale('fr');
      final byId = {for (final e in GunLabsAppCatalog.all) e.id: e};

      expect(byId[GunLabsAppId.gplay]!.tagline, 'Private video vault');
      expect(byId[GunLabsAppId.gfocus]!.tagline, 'Efficient time management');
      expect(byId[GunLabsAppId.gbalance]!.tagline, 'Ledger & habits');
      expect(byId[GunLabsAppId.gmemor]!.tagline, 'Smart notes');
      expect(byId[GunLabsAppId.gfeed]!.tagline, 'Local feed reader');

      expect(
        GunLabsAppCatalog.localizedTagline(byId[GunLabsAppId.gplay]!, zh),
        '私密本地视频播放器',
      );
      expect(
        GunLabsAppCatalog.localizedTagline(byId[GunLabsAppId.gfocus]!, zh),
        '高效时间管理',
      );
      expect(
        GunLabsAppCatalog.localizedTagline(byId[GunLabsAppId.gbalance]!, zh),
        '个人记账助手',
      );
      expect(
        GunLabsAppCatalog.localizedTagline(byId[GunLabsAppId.gmemor]!, zh),
        '笔记与知识库',
      );
      expect(
        GunLabsAppCatalog.localizedTagline(byId[GunLabsAppId.gfeed]!, zh),
        '本机订阅阅读器',
      );

      for (final e in GunLabsAppCatalog.all) {
        expect(GunLabsAppCatalog.localizedTagline(e, en), e.tagline);
        expect(GunLabsAppCatalog.localizedTagline(e, fr), e.tagline);
        expect(
          GunLabsAppCatalog.localizedTagline(e, const Locale('zh', 'Hant')),
          isNot(e.tagline),
        );
      }
    },
  );

  test(
    'every entry has non-empty name, tagline, openUrl, storeUrl, iconAsset',
    () {
      for (final e in GunLabsAppCatalog.all) {
        expect(e.name, isNotEmpty);
        expect(e.tagline, isNotEmpty);
        expect(e.openUrl, isNotEmpty);
        expect(e.storeUrl, isNotEmpty);
        expect(e.iconAsset, startsWith('packages/more_from_gunlabs/'));
        expect(e.bundleId, isNotEmpty);
        expect(e.storeId, isNotEmpty);
      }
    },
  );

  test('no catalog storeId/storeUrl is still a TODO_ASC placeholder', () {
    for (final e in GunLabsAppCatalog.all) {
      expect(e.storeId.startsWith('TODO_ASC_'), isFalse, reason: e.id.name);
      expect(e.storeUrl.startsWith('TODO_ASC_'), isFalse, reason: e.id.name);
      expect(e.storeUrl, startsWith('https://apps.apple.com/'));
      expect(e.storeUrl, contains(e.storeId));
    }
  });
}
