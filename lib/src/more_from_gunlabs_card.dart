import 'package:flutter/material.dart';

import 'gunlabs_app_catalog.dart';
import 'gunlabs_app_catalog_entry.dart';
import 'more_apps_launcher.dart';
import 'more_from_gunlabs_style.dart';

class MoreFromGunLabsCard extends StatefulWidget {
  const MoreFromGunLabsCard({
    super.key,
    required this.entry,
    required this.style,
    required this.width,
    required this.iconSize,
    required this.openLabel,
    required this.viewInStoreLabel,
    required this.launcher,
    this.onOpenFailed,
  });

  final GunLabsAppCatalogEntry entry;
  final MoreFromGunLabsStyle style;
  final double width;
  final double iconSize;
  final String openLabel;
  final String viewInStoreLabel;
  final MoreAppsLauncher launcher;
  final ValueChanged<GunLabsAppCatalogEntry>? onOpenFailed;

  @override
  State<MoreFromGunLabsCard> createState() => _MoreFromGunLabsCardState();
}

class _MoreFromGunLabsCardState extends State<MoreFromGunLabsCard> {
  late final Future<bool> _installed = widget.launcher.isInstalled(
    widget.entry,
  );
  bool _hovered = false;

  void _setHovered(bool value) {
    if (!mounted || _hovered == value) return;
    setState(() => _hovered = value);
  }

  Future<void> _open() async {
    final outcome = await widget.launcher.open(widget.entry);
    if (outcome == MoreAppsOpenOutcome.failed) {
      widget.onOpenFailed?.call(widget.entry);
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final entry = widget.entry;
    return FutureBuilder<bool>(
      future: _installed,
      builder: (context, snapshot) {
        final label = snapshot.data == true
            ? widget.openLabel
            : widget.viewInStoreLabel;
        final radius = BorderRadius.circular(style.cardRadius);
        final overlay =
            style.hoverOverlay ?? style.titleColor.withValues(alpha: 0.07);
        final hoverBorder = style.hoverBorderColor;
        final restingBorder = style.cardBorderColor;
        final Border? boxBorder;
        if (hoverBorder == null && restingBorder == null) {
          boxBorder = null;
        } else if (restingBorder == null) {
          boxBorder = Border.all(
            color: _hovered ? hoverBorder! : Colors.transparent,
            width: 1,
          );
        } else {
          boxBorder = Border.all(
            color: _hovered && hoverBorder != null
                ? hoverBorder
                : restingBorder,
            width: 1,
          );
        }
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => _setHovered(true),
          onExit: (_) => _setHovered(false),
          child: SizedBox(
            width: widget.width,
            child: AnimatedContainer(
              duration:
                  style.hoverDuration ?? const Duration(milliseconds: 140),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: _hovered
                    ? Color.alphaBlend(overlay, style.cardBackground)
                    : style.cardBackground,
                borderRadius: radius,
                border: boxBorder,
              ),
              child: Material(
                color: Colors.transparent,
                borderRadius: radius,
                child: InkWell(
                  borderRadius: radius,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: _open,
                  child: Padding(
                    // 描边 strokeInset 会再垫一层；有静止边时减掉，外缘到内容才等于 cardPadding。
                    padding: restingBorder == null
                        ? style.cardPadding
                        : style.cardPadding
                              .resolve(Directionality.of(context))
                              .subtract(boxBorder!.dimensions),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            style.iconRadiusFor(widget.iconSize),
                          ),
                          child: Image.asset(
                            entry.iconAsset.replaceFirst(
                              'packages/more_from_gunlabs/',
                              '',
                            ),
                            package: 'more_from_gunlabs',
                            width: widget.iconSize,
                            height: widget.iconSize,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => SizedBox(
                              width: widget.iconSize,
                              height: widget.iconSize,
                            ),
                          ),
                        ),
                        SizedBox(height: style.iconNameGap),
                        Text(
                          entry.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: style.resolveName(),
                        ),
                        SizedBox(height: style.nameTaglineGap),
                        Text(
                          GunLabsAppCatalog.localizedTagline(
                            entry,
                            Localizations.localeOf(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: style.resolveTagline(),
                        ),
                        SizedBox(height: style.taglineCtaGap),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: style.resolveCta(),
                              ),
                            ),
                            SizedBox(width: style.ctaChevronGap),
                            ExcludeSemantics(
                              child: Icon(
                                Icons.chevron_right_rounded,
                                size: 16,
                                color: style.resolveCta().color,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
