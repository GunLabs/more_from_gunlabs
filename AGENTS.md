# more_from_gunlabs

Cross-app "More from GunLabs" catalog, launcher, card, and horizontal strip.

## Commands

```bash
flutter pub get
flutter analyze --no-pub
flutter test
```

## Boundary

- Catalog, launch, and the shared card/strip only. Each app keeps its own theme and passes style in.
- Bundled icons use the asset prefix `packages/more_from_gunlabs/assets/icons/`.
- Depend on the git tag. Do not point docs at a monorepo path.
