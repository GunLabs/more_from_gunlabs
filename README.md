# more_from_gunlabs

Cross-app "More from GunLabs" catalog, launcher, card, and horizontal strip for GunLabs Flutter apps.

## Public API

- `GunLabsAppCatalog` / `GunLabsAppCatalogEntry` — app catalog entries
- `MoreAppsLauncher` — opens another GunLabs app by URL scheme
- `MoreFromGunLabsCard` — single app card
- `MoreFromGunLabsStrip` — horizontal strip of app cards
- `MoreFromGunLabsStyle` — style configuration

Bundled app icons are package assets with the prefix `packages/more_from_gunlabs/assets/icons/`.

## Installation

```yaml
dependencies:
  more_from_gunlabs:
    git:
      url: https://github.com/GunLabs/more_from_gunlabs.git
      ref: v0.1.0
```

Host apps must declare `LSApplicationQueriesSchemes` in `Info.plist` for sibling apps they want to open.

## Development

```bash
flutter pub get
flutter analyze --no-pub
flutter test
```

## License

MIT. See [LICENSE](LICENSE).
