# LumaLeaf Showcase

[English](README.md) · 简体中文

这个 Flutter 示例集展示 [LumaLeaf UI](https://github.com/LumaLeaf/lumaleaf-ui) 与 [Design](https://github.com/LumaLeaf/lumaleaf-design) 的组合效果。[示例页面](lib/screens.dart)使用[模拟数据](lib/fixtures.dart)演示标签、目录、搜索与阅读模式。阅读真实 PDF 请使用 [LumaLeaf Reader](https://github.com/LumaLeaf/lumaleaf-reader)。

[渲染测试](test/shots_test.dart)将图片保存到 `build/shots/`。如需呈现 Windows 字体，请在 Windows 上运行，并将 `FLUTTER_ROOT` 设为 Flutter SDK 目录。

## 运行测试 · Flutter 3.41.8

```sh
flutter pub get
flutter analyze --no-fatal-infos
flutter test
```

[Apache-2.0](LICENSE) · [NOTICE](NOTICE)
