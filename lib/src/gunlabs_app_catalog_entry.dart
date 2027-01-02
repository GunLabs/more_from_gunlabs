import 'package:flutter/foundation.dart';

enum GunLabsAppId { gplay, gfocus, gbalance, gmemor, gfeed }

@immutable
class GunLabsAppCatalogEntry {
  const GunLabsAppCatalogEntry({
    required this.id,
    required this.bundleId,
    required this.name,
    required this.tagline,
    required this.iconAsset,
    required this.openUrl,
    required this.storeId,
    required this.storeUrl,
  });

  final GunLabsAppId id;
  final String bundleId;
  final String name;
  final String tagline;
  final String iconAsset;
  final String openUrl;
  final String storeId;
  final String storeUrl;
}
