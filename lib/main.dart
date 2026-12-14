import 'package:flutter/material.dart';

import 'screens.dart';
import 'package:lumaleaf_design/lumaleaf_design.dart';

void main() {
  runApp(const DesignGallery());
}

/// A runnable gallery of the design stills. `flutter run -d windows`.
class DesignGallery extends StatefulWidget {
  const DesignGallery({super.key});

  @override
  State<DesignGallery> createState() => _DesignGalleryState();
}

class _DesignGalleryState extends State<DesignGallery> {
  int index = 1;

  static const entries = <String, Widget>{
    '01 起始页': StartScreen(),
    '02 阅读器 · 缩略图': ReaderScreen(),
    '03 阅读器 · 搜索': ReaderScreen(
      sidebar: 'search',
      searchOpen: true,
      highlights: ['显示列表'],
    ),
    '04 阅读器 · 目录': ReaderScreen(sidebar: 'toc'),
    '05 专注模式': ZenScreen(),
    '06 深色': ReaderScreen(c: InkColors.dark, sidebar: 'thumbs'),
    '07 方向 B · 纸感': PaperScreen(),
  };

  @override
  Widget build(BuildContext context) {
    final names = entries.keys.toList();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Segoe UI',
        fontFamilyFallback: const ['Deng'],
      ),
      home: Scaffold(
        backgroundColor: const Color(0xFF1A1A1A),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      children: [
                        for (var i = 0; i < names.length; i++)
                          TextButton(
                            onPressed: () => setState(() => index = i),
                            child: Text(
                              names[i],
                              style: TextStyle(
                                fontSize: 12,
                                color: i == index
                                    ? Colors.white
                                    : Colors.white54,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  const design = Size(1440, 900);
                  final scale = (box.maxWidth / design.width)
                      .clamp(0.2, 1.0)
                      .toDouble();
                  return Center(
                    child: Transform.scale(
                      scale: scale,
                      child: SizedBox(
                        width: design.width,
                        height: design.height,
                        child: entries[names[index]],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
