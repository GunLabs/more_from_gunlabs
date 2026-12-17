import 'package:flutter_test/flutter_test.dart';
import 'package:more_from_gunlabs/more_from_gunlabs.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  final focus = GunLabsAppCatalog.all
      .firstWhere((e) => e.id == GunLabsAppId.gfocus);

  test('isInstalled true when canLaunchUrl(openUrl) is true', () async {
    final launcher = MoreAppsLauncher(
      canLaunchUrlFn: (uri) async => uri.scheme == 'gfocus',
      launchUrlFn: (uri, {LaunchMode? mode}) async => true,
    );
    expect(await launcher.isInstalled(focus), isTrue);
  });

  test('open uses deep link when installed', () async {
    final launched = <Uri>[];
    final launcher = MoreAppsLauncher(
      canLaunchUrlFn: (uri) async => uri.scheme == 'gfocus',
      launchUrlFn: (uri, {LaunchMode? mode}) async {
        expect(mode, LaunchMode.externalApplication);
        launched.add(uri);
        return true;
      },
    );
    expect(await launcher.open(focus), MoreAppsOpenOutcome.openedDeepLink);
    expect(launched.single.toString(), 'gfocus://');
  });

  test('open falls back to store URL when not installed', () async {
    final launched = <Uri>[];
    final launcher = MoreAppsLauncher(
      canLaunchUrlFn: (_) async => false,
      launchUrlFn: (uri, {LaunchMode? mode}) async {
        expect(mode, LaunchMode.externalApplication);
        launched.add(uri);
        return true;
      },
    );
    expect(await launcher.open(focus), MoreAppsOpenOutcome.openedStore);
    expect(launched.single.toString(), focus.storeUrl);
  });

  test('open falls back to store when deep link launch returns false', () async {
    final launched = <Uri>[];
    final launcher = MoreAppsLauncher(
      canLaunchUrlFn: (uri) async => uri.scheme == 'gfocus',
      launchUrlFn: (uri, {LaunchMode? mode}) async {
        launched.add(uri);
        return uri.scheme != 'gfocus';
      },
    );
    expect(await launcher.open(focus), MoreAppsOpenOutcome.openedStore);
    expect(launched.map((u) => u.scheme).toList(), ['gfocus', 'https']);
  });


  test('open falls back to store URL for GPlay when not installed', () async {
    final gplay = GunLabsAppCatalog.all
        .firstWhere((e) => e.id == GunLabsAppId.gplay);
    final launched = <Uri>[];
    final launcher = MoreAppsLauncher(
      canLaunchUrlFn: (_) async => false,
      launchUrlFn: (uri, {LaunchMode? mode}) async {
        launched.add(uri);
        return true;
      },
    );
    expect(await launcher.open(gplay), MoreAppsOpenOutcome.openedStore);
    expect(launched.single.toString(), gplay.storeUrl);
    expect(gplay.storeId, '6755080375');
  });

  test('open returns failed for TODO_ASC store URL when not installed', () async {
    // Defensive path: real catalog no longer has placeholders; use a fake entry.
    const pending = GunLabsAppCatalogEntry(
      id: GunLabsAppId.gplay,
      bundleId: 'cn.gunlabs.gplay',
      name: 'GPlay',
      tagline: 'Private video vault',
      iconAsset: 'packages/more_from_gunlabs/assets/icons/gplay.png',
      openUrl: 'gplay://',
      storeId: 'TODO_ASC_FAKE_STORE_ID',
      storeUrl: 'TODO_ASC_FAKE_STORE_URL',
    );
    final launcher = MoreAppsLauncher(
      canLaunchUrlFn: (_) async => false,
      launchUrlFn: (uri, {LaunchMode? mode}) async => true,
    );
    expect(await launcher.open(pending), MoreAppsOpenOutcome.failed);
  });

  test('launcher API surface has no StoreKit symbols', () async {
    expect(MoreAppsOpenOutcome.values, containsAll([
      MoreAppsOpenOutcome.openedDeepLink,
      MoreAppsOpenOutcome.openedStore,
      MoreAppsOpenOutcome.failed,
    ]));
    expect(MoreAppsOpenOutcome.values.length, 3);
  });
}
