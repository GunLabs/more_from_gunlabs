import 'package:flutter/widgets.dart';

import 'gunlabs_app_catalog_entry.dart';

class GunLabsAppCatalog {
  static const List<GunLabsAppCatalogEntry> all = [
    GunLabsAppCatalogEntry(
      id: GunLabsAppId.gplay,
      bundleId: 'cn.gunlabs.gplay',
      name: 'GPlay',
      tagline: 'Private video vault',
      iconAsset: 'packages/more_from_gunlabs/assets/icons/gplay.png',
      openUrl: 'gplay://',
      storeId: '6755080375',
      storeUrl:
          'https://apps.apple.com/us/app/gplay-private-video-player/id6755080375',
    ),
    GunLabsAppCatalogEntry(
      id: GunLabsAppId.gfocus,
      bundleId: 'com.gunther.lau.gfocus',
      name: 'GFocus',
      tagline: 'Efficient time management',
      iconAsset: 'packages/more_from_gunlabs/assets/icons/gfocus.png',
      openUrl: 'gfocus://',
      storeId: '6753040446',
      storeUrl:
          'https://apps.apple.com/us/app/gfocus-efficient-time-mgmt/id6753040446',
    ),
    GunLabsAppCatalogEntry(
      id: GunLabsAppId.gbalance,
      bundleId: 'cn.gunlabs.gbalance',
      name: 'GBalance',
      tagline: 'Ledger & habits',
      iconAsset: 'packages/more_from_gunlabs/assets/icons/gbalance.png',
      openUrl: 'gbalance://',
      storeId: '6756543531',
      storeUrl:
          'https://apps.apple.com/us/app/gbalance-minimalist-ledger/id6756543531',
    ),
    GunLabsAppCatalogEntry(
      id: GunLabsAppId.gmemor,
      bundleId: 'cn.gunlabs.gmemor',
      name: 'GMemor',
      tagline: 'Smart notes',
      iconAsset: 'packages/more_from_gunlabs/assets/icons/gmemor.png',
      openUrl: 'gmemor://',
      storeId: '6757518386',
      storeUrl:
          'https://apps.apple.com/us/app/gmemor-private-notes-writer/id6757518386',
    ),
    GunLabsAppCatalogEntry(
      id: GunLabsAppId.gfeed,
      bundleId: 'cn.gunlabs.gfeed',
      name: 'GFeed',
      tagline: 'Local feed reader',
      iconAsset: 'packages/more_from_gunlabs/assets/icons/gfeed.png',
      openUrl: 'gfeed://',
      storeId: '6845568121',
      storeUrl: 'https://apps.apple.com/us/app/gfeed/id6845568121',
    ),
  ];

  static List<GunLabsAppCatalogEntry> forHost(GunLabsAppId host) =>
      all.where((e) => e.id != host).toList(growable: false);

  /// `zh*` → 中文；其余回落到条目上的英文 tagline。
  static String localizedTagline(GunLabsAppCatalogEntry entry, Locale locale) {
    if (locale.languageCode.toLowerCase() != 'zh') return entry.tagline;
    return switch (entry.id) {
      GunLabsAppId.gplay => '私密本地视频播放器',
      GunLabsAppId.gfocus => '高效时间管理',
      GunLabsAppId.gbalance => '个人记账助手',
      GunLabsAppId.gmemor => '笔记与知识库',
      GunLabsAppId.gfeed => '本机订阅阅读器',
    };
  }
}
