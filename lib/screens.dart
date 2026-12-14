import 'package:flutter/material.dart';

import 'components.dart';
import 'fixtures.dart';
import 'package:lumaleaf_design/lumaleaf_design.dart';
import 'package:lumaleaf_shell/shell.dart';

/// ---------------------------------------------------------------------------
/// 01 — Start surface (empty state + recents)
/// ---------------------------------------------------------------------------

class StartScreen extends StatelessWidget {
  const StartScreen({super.key, this.c = InkColors.light});

  final InkColors c;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: c.chrome,
      child: Column(
        children: [
          Container(
            height: M.titleBar,
            padding: const EdgeInsets.only(left: 12),
            child: Row(
              children: [
                BrandMark(size: 17, accent: c.accent),
                const SizedBox(width: 8),
                Text(
                  'Quirewise Reader',
                  style: T.ui12.copyWith(
                    color: c.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                GhostButton(icon: Icons.settings_outlined, c: c),
                const SizedBox(width: 4),
                WindowButtons(c: c),
              ],
            ),
          ),
          HDivider(color: c.chromeLine),
          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: 560,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(36, 34, 28, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '继续阅读',
                          style: T.ui20.copyWith(
                            color: c.text,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '最近打开的文档会保留页码与缩放',
                          style: T.ui12.copyWith(color: c.textTertiary),
                        ),
                        const SizedBox(height: 18),
                        for (final d in MockDoc.recents) _recent(d),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 34, 40, 24),
                    child: Column(
                      children: [
                        const Spacer(),
                        _dropZone(),
                        const SizedBox(height: 18),
                        Text(
                          '支持加密 PDF · 5 000 页以上的文档',
                          style: T.ui11.copyWith(color: c.textTertiary),
                        ),
                        const Spacer(),
                        _shortcutHints(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(height: 1, color: c.chromeLine),
        ],
      ),
    );
  }

  Widget _recent(RecentDoc d) {
    final done = d.progress >= 1;
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 11),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.chromeLine),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 38,
            decoration: BoxDecoration(
              color: c.chrome,
              border: Border.all(color: c.chromeLine),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Icon(
              Icons.picture_as_pdf_outlined,
              size: 14,
              color: c.textTertiary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        d.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: T.ui13.copyWith(
                          color: c.text,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      done ? '已读完' : '${(d.progress * 100).round()}%',
                      style: T.numSm.copyWith(
                        color: done ? c.textTertiary : c.accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(
                      '${d.pages} 页',
                      style: T.ui11.copyWith(color: c.textTertiary),
                    ),
                    const SizedBox(width: 8),
                    Text('·', style: T.ui11.copyWith(color: c.textTertiary)),
                    const SizedBox(width: 8),
                    Text(
                      d.opened,
                      style: T.ui11.copyWith(color: c.textTertiary),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        d.path,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: T.ui11.copyWith(
                          color: c.textTertiary.withValues(alpha: 0.75),
                        ),
                      ),
                    ),
                  ],
                ),
                if (!done) ...[
                  const SizedBox(height: 7),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(1),
                    child: LinearProgressIndicator(
                      value: d.progress,
                      minHeight: 2,
                      backgroundColor: c.chrome,
                      valueColor: AlwaysStoppedAnimation(
                        c.accent.withValues(alpha: 0.75),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dropZone() {
    return SizedBox(
      width: 500,
      height: 350,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: c.shadow.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: CustomPaint(
          painter: DashedRectPainter(
            color: const Color(0xFFC9C3B9),
            radius: 12,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: c.accentSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.note_add_outlined,
                    size: 24,
                    color: c.accent,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  '把 PDF 拖到这里',
                  style: T.ui16.copyWith(
                    color: c.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text('打开即读，不等待', style: T.ui12.copyWith(color: c.textTertiary)),
                const SizedBox(height: 18),
                Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: c.accent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    widthFactor: 1,
                    child: Text(
                      '选择文件…',
                      style: T.ui12.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    KeyCap(label: 'Ctrl', c: c),
                    const SizedBox(width: 3),
                    KeyCap(label: 'O', c: c),
                    const SizedBox(width: 7),
                    Text(
                      '从最近列表继续',
                      style: T.ui11.copyWith(color: c.textTertiary),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _shortcutHints() {
    final items = <(String, String)>[
      ('Ctrl O', '打开'),
      ('Ctrl F', '搜索'),
      ('Ctrl B', '侧栏'),
      ('F11', '全屏'),
    ];
    return Row(
      children: [
        for (final (k, v) in items) ...[
          KeyCap(label: k, c: c),
          const SizedBox(width: 5),
          Text(v, style: T.ui11.copyWith(color: c.textTertiary)),
          const SizedBox(width: 16),
        ],
        const Spacer(),
        Text('LumaLeaf Showcase', style: T.ui11.copyWith(color: c.textTertiary)),
      ],
    );
  }
}

/// ---------------------------------------------------------------------------
/// 02/03/05 — Reader shell
/// ---------------------------------------------------------------------------

class ReaderScreen extends StatelessWidget {
  const ReaderScreen({
    super.key,
    this.c = InkColors.light,
    this.sidebar = 'thumbs',
    this.searchOpen = false,
    this.page = 12,
    this.zoom = 90,
    this.pageWidth = 520,
    this.highlights = const [],
  });

  final InkColors c;
  final String sidebar;
  final bool searchOpen;
  final int page;
  final int zoom;
  final double pageWidth;
  final List<String> highlights;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: c.chrome,
      child: Column(
        children: [
          Container(
            height: M.titleBar,
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                BrandMark(size: 16, accent: c.accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TabStrip(tabs: MockDoc.tabs, active: 0, c: c),
                  ),
                ),
                WindowButtons(c: c),
              ],
            ),
          ),
          HDivider(color: c.chromeLine),
          ToolBar(c: c, page: page, pages: 148, zoom: zoom),
          Expanded(
            child: Row(
              children: [
                SidebarFrame(
                  c: c,
                  selected: sidebar == 'thumbs'
                      ? 0
                      : sidebar == 'toc'
                      ? 1
                      : 2,
                  icons: const [
                    Icons.grid_view_outlined,
                    Icons.toc,
                    Icons.search,
                  ],
                  body: _sidebarBody(),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Container(
                          color: c.canvas,
                          child: ClipRect(
                            child: OverflowBox(
                              alignment: Alignment.topCenter,
                              maxHeight: double.infinity,
                              child: Transform.translate(
                                offset: const Offset(0, 16),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    DocPage(
                                      width: pageWidth,
                                      pageNo: page,
                                      cd: c,
                                      highlights: highlights,
                                    ),
                                    const SizedBox(height: 16),
                                    DocPage(
                                      width: pageWidth,
                                      pageNo: page + 1,
                                      cd: c,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      _scrollbar(),
                      if (searchOpen || sidebar == 'search')
                        Positioned(top: 10, right: 20, child: _searchBar()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          StatusBar(c: c, page: page, pages: 148),
        ],
      ),
    );
  }

  Widget _sidebarBody() {
    switch (sidebar) {
      case 'toc':
        return TocPane(c: c, activePage: page);
      case 'search':
        return SearchPane(c: c, query: '显示列表');
      default:
        return ThumbPane(c: c, activePage: page);
    }
  }

  Widget _scrollbar() {
    return Positioned(
      right: 6,
      top: 150,
      child: Container(
        width: 6,
        height: 240,
        decoration: BoxDecoration(
          color: c.scrollbar.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      width: 430,
      height: 38,
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.accent.withValues(alpha: 0.55)),
        borderRadius: BorderRadius.circular(7),
        boxShadow: [
          BoxShadow(
            color: c.shadow.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Icon(Icons.search, size: 15, color: c.textTertiary),
          const SizedBox(width: 8),
          Text('显示列表', style: T.ui13.copyWith(color: c.text)),
          const SizedBox(width: 8),
          Container(width: 1, height: 14, color: c.accent),
          const Spacer(),
          Text('1 / 3', style: T.numSm.copyWith(color: c.textTertiary)),
          const SizedBox(width: 8),
          GhostButton(
            icon: Icons.keyboard_arrow_up,
            c: c,
            size: 24,
            iconSize: 16,
          ),
          GhostButton(
            icon: Icons.keyboard_arrow_down,
            c: c,
            size: 24,
            iconSize: 16,
          ),
          Container(width: 1, height: 14, color: c.chromeLine),
          GhostButton(icon: Icons.close, c: c, size: 24, iconSize: 14),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// 04 — Zen mode
/// ---------------------------------------------------------------------------

class ZenScreen extends StatelessWidget {
  const ZenScreen({super.key});

  static const c = InkColors.dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F0F0F),
      child: Stack(
        children: [
          const Positioned.fill(
            child: Center(
              child: DocPage(
                width: 540,
                pageNo: 12,
                cd: InkColors.dark,
                showShadow: false,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 18,
            child: Center(child: _pill()),
          ),
          Positioned(
            right: 6,
            top: 320,
            child: Container(
              width: 5,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill() {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0xF21C1C1C),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _cell('12 / 148'),
          _sep(),
          _cell('90%'),
          _sep(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Esc 退出',
              style: T.ui11.copyWith(color: const Color(0xFF8E8981)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cell(String t) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: Text(t, style: T.numSm.copyWith(color: const Color(0xFFD8D3CA))),
  );

  Widget _sep() =>
      Container(width: 1, height: 12, color: const Color(0xFF3A3A3A));
}

/// ---------------------------------------------------------------------------
/// 06 — Direction B ("Paper")
/// ---------------------------------------------------------------------------

class PaperScreen extends StatelessWidget {
  const PaperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: PaperColors.canvas,
      child: Stack(
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 26),
                child: DocPage(
                  width: 560,
                  pageNo: 12,
                  cd: InkColors.light.copyWithPaper(),
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            top: 14,
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: PaperColors.accent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Icon(
                    Icons.book_outlined,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 9),
                Text(
                  '渲染管线设计.pdf',
                  style: T.ui12.copyWith(
                    color: PaperColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '已自动保存',
                  style: T.ui11.copyWith(color: PaperColors.textTertiary),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 22,
            child: Center(child: _capsule()),
          ),
        ],
      ),
    );
  }

  Widget _capsule() {
    Widget sep() => Container(
      width: 1,
      height: 16,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: PaperColors.line,
    );
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: PaperColors.capsule,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: PaperColors.line),
        boxShadow: [
          const BoxShadow(
            color: PaperColors.shadow,
            blurRadius: 22,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _pillBtn(Icons.grid_view_outlined),
          _pillBtn(Icons.search),
          sep(),
          _pillNum('12'),
          Text(
            ' / 148',
            style: T.numSm.copyWith(color: PaperColors.textTertiary),
          ),
          sep(),
          _pillNum('85%'),
          sep(),
          _pillBtn(Icons.rotate_right),
          _pillBtn(Icons.bookmark_border),
          _pillBtn(Icons.more_horiz),
        ],
      ),
    );
  }

  Widget _pillBtn(IconData i) => Container(
    width: 34,
    height: 32,
    alignment: Alignment.center,
    child: Icon(i, size: 16, color: PaperColors.textSecondary),
  );

  Widget _pillNum(String t) => Container(
    height: 26,
    padding: const EdgeInsets.symmetric(horizontal: 9),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: PaperColors.accentSoft,
      borderRadius: BorderRadius.circular(13),
    ),
    child: Text(
      t,
      style: T.numSm.copyWith(
        color: PaperColors.accent,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

extension PaperTokens on InkColors {
  InkColors copyWithPaper() {
    return const InkColors(
      canvas: PaperColors.canvas,
      surface: PaperColors.surface,
      chrome: PaperColors.chrome,
      chromeLine: PaperColors.line,
      sidebar: PaperColors.surface,
      sidebarLine: PaperColors.line,
      text: PaperColors.text,
      textSecondary: PaperColors.textSecondary,
      textTertiary: PaperColors.textTertiary,
      accent: PaperColors.accent,
      accentSoft: PaperColors.accentSoft,
      hover: Color(0x0A2B2620),
      pressed: Color(0x142B2620),
      hit: PaperColors.hit,
      hitCurrent: Color(0xFFE0A93B),
      shadow: PaperColors.shadow,
      page: PaperColors.page,
      pageText: PaperColors.pageText,
      pageMuted: Color(0xFF9A8F7E),
      pageRule: Color(0xFFE9E1D2),
      scrollbar: Color(0x332B2620),
    );
  }
}
