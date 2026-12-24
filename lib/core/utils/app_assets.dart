import 'package:lazy_asset_generator/lazy_asset_generator.dart';

part 'app_assets.g.dart';

/// Generated typed asset manager powered by `lazy_asset_generator`.
///
/// Regenerate after adding or renaming assets:
/// ```bash
/// dart run lazy_asset_generator --sync-pubspec
/// ```
@GenerateAssets(
  folders: ['icon', 'icons', 'images/boarding', 'gif'],
  recursive: true,
)
class AssetManager extends _AssetManagerContext {}

/// Shared typed asset accessor instance.
final appAssets = AssetManager();
