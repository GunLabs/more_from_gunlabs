import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('more_from_gunlabs lib never imports StoreKit / IAP packages', () {
    final dir = Directory('lib');
    final bad = <String>[];
    for (final f in dir.listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart')) continue;
      final t = f.readAsStringSync();
      if (t.contains('store_kit') ||
          t.contains('in_app_purchase') ||
          t.contains('SKStoreProductView')) {
        bad.add(f.path);
      }
    }
    expect(bad, isEmpty);
  });
}
