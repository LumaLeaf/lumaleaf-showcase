# LumaLeaf Showcase

English · [简体中文](README.zh-CN.md)

A Flutter gallery of [LumaLeaf UI](https://github.com/LumaLeaf/lumaleaf-ui) and [Design](https://github.com/LumaLeaf/lumaleaf-design). The [screens](lib/screens.dart) use [sample data](lib/fixtures.dart) to demonstrate tabs, outlines, search and reading modes. For real PDFs, use [LumaLeaf Reader](https://github.com/LumaLeaf/lumaleaf-reader).

The [rendering tests](test/shots_test.dart) write images to `build/shots/`. For Windows typography, run on Windows with `FLUTTER_ROOT` set to the Flutter SDK directory.

## Run the tests · Flutter 3.41.8

```sh
flutter pub get
flutter analyze --no-fatal-infos
flutter test
```

[Apache-2.0](LICENSE) · [NOTICE](NOTICE)
