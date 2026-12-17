import 'package:url_launcher/url_launcher.dart';

import 'gunlabs_app_catalog_entry.dart';

enum MoreAppsOpenOutcome {
  openedDeepLink,
  openedStore,
  failed,
}

typedef CanLaunchUrlFn = Future<bool> Function(Uri url);
typedef LaunchUrlFn = Future<bool> Function(
  Uri url, {
  LaunchMode? mode,
});

class MoreAppsLauncher {
  MoreAppsLauncher({
    CanLaunchUrlFn? canLaunchUrlFn,
    LaunchUrlFn? launchUrlFn,
  })  : _canLaunch = canLaunchUrlFn ?? canLaunchUrl,
        _launch = launchUrlFn ??
            ((uri, {LaunchMode? mode}) => launchUrl(
                  uri,
                  mode: mode ?? LaunchMode.externalApplication,
                ));

  final CanLaunchUrlFn _canLaunch;
  final LaunchUrlFn _launch;

  Future<bool> isInstalled(GunLabsAppCatalogEntry entry) async {
    final uri = Uri.tryParse(entry.openUrl);
    if (uri == null) return false;
    return _canLaunch(uri);
  }

  /// Installed → deep link. Fail / not installed → official store URL external.
  /// Never uses StoreKit / in-app product page.
  Future<MoreAppsOpenOutcome> open(GunLabsAppCatalogEntry entry) async {
    final openUri = Uri.tryParse(entry.openUrl);
    if (openUri != null && await _canLaunch(openUri)) {
      final ok = await _launch(openUri, mode: LaunchMode.externalApplication);
      if (ok) return MoreAppsOpenOutcome.openedDeepLink;
    }
    if (entry.storeUrl.startsWith('TODO_ASC_')) {
      return MoreAppsOpenOutcome.failed;
    }
    final storeUri = Uri.tryParse(entry.storeUrl);
    if (storeUri == null) return MoreAppsOpenOutcome.failed;
    final ok = await _launch(storeUri, mode: LaunchMode.externalApplication);
    return ok ? MoreAppsOpenOutcome.openedStore : MoreAppsOpenOutcome.failed;
  }
}
