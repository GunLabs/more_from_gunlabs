import 'package:flutter/material.dart';

import 'gunlabs_app_catalog.dart';
import 'gunlabs_app_catalog_entry.dart';
import 'more_apps_launcher.dart';
import 'more_from_gunlabs_card.dart';
import 'more_from_gunlabs_style.dart';

class MoreFromGunLabsStrip extends StatelessWidget {
  const MoreFromGunLabsStrip({
    super.key,
    required this.hostId,
    required this.style,
    required this.title,
    required this.openLabel,
    required this.viewInStoreLabel,
    this.launcher,
    this.onOpenFailed,
  }) : _forceEmpty = false;

  @visibleForTesting
  const MoreFromGunLabsStrip.debugEmpty({
    super.key,
    required this.style,
    required this.title,
    required this.openLabel,
    required this.viewInStoreLabel,
  }) : hostId = GunLabsAppId.gplay,
       launcher = null,
       onOpenFailed = null,
       _forceEmpty = true;

  final GunLabsAppId hostId;
  final MoreFromGunLabsStyle style;
  final String title;
  final String openLabel;
  final String viewInStoreLabel;
  final MoreAppsLauncher? launcher;
  final ValueChanged<GunLabsAppCatalogEntry>? onOpenFailed;
  final bool _forceEmpty;

  @override
  Widget build(BuildContext context) {
    final entries = _forceEmpty
        ? const <GunLabsAppCatalogEntry>[]
        : GunLabsAppCatalog.forHost(hostId);
    if (entries.isEmpty) return const SizedBox.shrink();

    final resolvedLauncher = launcher ?? MoreAppsLauncher();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (style.showTitle) Text(title, style: style.resolveTitle()),
        if (style.showTitle) const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide =
                constraints.maxWidth >= 3 * style.cardWidthWide + 2 * style.gap;
            final cardWidth = style.widthFor(wide: wide);
            final iconSize = style.iconSizeFor(wide: wide);
            final rowWidth =
                entries.length * cardWidth + (entries.length - 1) * style.gap;
            final fits = rowWidth <= constraints.maxWidth;
            final row = Row(
              children: [
                for (var i = 0; i < entries.length; i++) ...[
                  if (i > 0) SizedBox(width: style.gap),
                  MoreFromGunLabsCard(
                    entry: entries[i],
                    style: style,
                    width: cardWidth,
                    iconSize: iconSize,
                    openLabel: openLabel,
                    viewInStoreLabel: viewInStoreLabel,
                    launcher: resolvedLauncher,
                    onOpenFailed: onOpenFailed,
                  ),
                ],
              ],
            );
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: style.scrollPadding,
              physics: fits ? const NeverScrollableScrollPhysics() : null,
              child: row,
            );
          },
        ),
      ],
    );
  }
}
