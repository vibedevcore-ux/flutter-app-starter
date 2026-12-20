# Flutter App Starter

A Dart workspace with four packages for building Flutter apps. Use the packages together or copy the ones you need into an existing workspace. The host app supplies the entry point, assets and service configuration.

| Package | What it provides |
| --- | --- |
| [app_core](packages/app_core) | Typed results, exceptions and use case interfaces in pure Dart |
| [app_config](packages/app_config) | Environment parsing, app flavors and configuration models |
| [design_system](packages/design_system) | Light and dark Material themes, typography and spacing |
| [shared_ui](packages/shared_ui) | Buttons, text fields, cards, section headers, loading indicators and error views |

## Run the checks

Tested with Flutter 3.44.8. From the repository root, run these commands.

```sh
flutter pub get
dart analyze packages
flutter test --no-pub packages/app_core/test packages/app_config/test packages/design_system/test packages/shared_ui/test
```

## Use the widgets

Add the package directories to your Dart workspace. In the host app, add `design_system` and `shared_ui` as dependencies at version `^0.1.0`. The workspace resolves their local dependencies. This example switches between the light and dark themes with the system setting.

```dart
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

void main() {
  runApp(
    MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const Scaffold(
        body: Center(child: AppCard(child: Text('Welcome'))),
      ),
    ),
  );
}
```

The themes request Inter. Bundle Inter in your host app to use that typeface, or let Flutter fall back to the platform font.

## License

[MIT](LICENSE)
