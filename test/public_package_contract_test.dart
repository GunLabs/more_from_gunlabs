import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('public package metadata is ready for release', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final readme = File('README.md').readAsStringSync();
    final license = File('LICENSE').readAsStringSync();
    expect(pubspec, contains('name: more_from_gunlabs'));
    expect(pubspec, contains('version: 0.2.0'));
    expect(pubspec, contains('publish_to: none'));
    expect(license, contains('MIT License'));
    expect(license, contains('Copyright (c) 2026 GunLabs'));
    expect(readme, contains('MoreFromGunLabsStrip'));
    expect(readme, contains('assets/icons/'));
    for (final entity in Directory('test').listSync(recursive: true)) {
      if (entity is File && entity.path.endsWith('.dart')) {
        if (entity.path == 'test/public_package_contract_test.dart') continue;
        expect(
          entity.readAsStringSync().contains('apps/'),
          isFalse,
          reason: entity.path,
        );
      }
    }
  });
}
