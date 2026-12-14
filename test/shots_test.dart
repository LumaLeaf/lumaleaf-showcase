import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lumaleaf_showcase/screens.dart';
import 'package:lumaleaf_design/lumaleaf_design.dart';

/// Renders the design stills to `shots/*.png` with real system fonts.
///
///     flutter test test/shots_test.dart
///
/// The fonts are read from the Windows font directory instead of being bundled:
/// they are used only to produce review images, never shipped.
const _fontDir = r'C:\Windows\Fonts';

Future<void> _load(String family, List<String> files) async {
  final loader = FontLoader(family);
  var any = false;
  for (final f in files) {
    final file = File('$_fontDir\\$f');
    if (!file.existsSync()) continue;
    final bytes = file.readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    any = true;
  }
  if (any) await loader.load();
}

/// Icons are shipped with the engine, but `flutter test` does not register the
/// Material Icons family, so every `Icon` would render as tofu without this.
Future<void> _loadMaterialIcons() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  final candidates = <String>[
    if (root != null)
      '$root\\bin\\cache\\artifacts\\material_fonts\\materialicons-regular.otf',
  ];
  for (final path in candidates) {
    final file = File(path);
    if (!file.existsSync()) continue;
    final loader = FontLoader('MaterialIcons')
      ..addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
    await loader.load();
    return;
  }
  // ignore: avoid_print
  print('warning: MaterialIcons font not found, icons will be tofu');
}

const _design = Size(1440, 900);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await _load('Segoe UI', ['segoeui.ttf', 'segoeuib.ttf']);
    await _load('Deng', ['Deng.ttf']);
    await _load('Consolas', ['consola.ttf']);
    await _loadMaterialIcons();
  });

  Future<void> shot(WidgetTester tester, String name, Widget screen) async {
    tester.view.physicalSize = _design;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final key = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Segoe UI',
          fontFamilyFallback: const ['Deng'],
          scaffoldBackgroundColor: Colors.transparent,
        ),
        home: DefaultTextStyle(
          // flutter_test installs a red 48px monospace style with a yellow
          // underline; `Text` merges it, so a sane base is required.
          style: const TextStyle(
            decoration: TextDecoration.none,
            color: Color(0xFF1C1B19),
            fontSize: 12,
            fontFamily: 'Segoe UI',
            fontFamilyFallback: ['Deng'],
          ),
          child: Center(
            child: RepaintBoundary(
              key: key,
              child: SizedBox(
                width: _design.width,
                height: _design.height,
                child: screen,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));

    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;

    // Must run inside runAsync: an un-awaited engine future left by toImage
    // deadlocks the binding for every following test.
    final bytes = await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: 2);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return data!.buffer.asUint8List();
    });

    final file = File('build/shots/$name.png');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(bytes!);
    // ignore: avoid_print
    print('shot: ${file.path}');
  }

  testWidgets('01 start', (t) => shot(t, '01_start', const StartScreen()));

  testWidgets(
    '02 reader light',
    (t) => shot(t, '02_reader_light', const ReaderScreen()),
  );

  testWidgets(
    '03 reader search',
    (t) => shot(
      t,
      '03_reader_search',
      const ReaderScreen(
        sidebar: 'search',
        searchOpen: true,
        highlights: ['显示列表'],
      ),
    ),
  );

  testWidgets(
    '04 reader toc',
    (t) => shot(t, '04_reader_toc', const ReaderScreen(sidebar: 'toc')),
  );

  testWidgets('05 zen', (t) => shot(t, '05_zen', const ZenScreen()));

  testWidgets(
    '06 dark',
    (t) => shot(
      t,
      '06_reader_dark',
      const ReaderScreen(c: InkColors.dark, sidebar: 'thumbs'),
    ),
  );

  testWidgets('07 paper', (t) => shot(t, '07_paper', const PaperScreen()));
}
