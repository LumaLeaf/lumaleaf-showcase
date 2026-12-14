import 'package:flutter/material.dart';

import 'package:lumaleaf_design/lumaleaf_design.dart';
import 'fixtures.dart';

/// 预览专用的内容面板与假页面（P1 会被真实 renderer / view model 取代）。

class ThumbPane extends StatelessWidget {
  const ThumbPane({super.key, required this.c, required this.activePage});

  final InkColors c;
  final int activePage;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
      children: [
        for (final t in MockDoc.thumbs) _thumb(t, t.page == activePage),
      ],
    );
  }

  Widget _thumb(ThumbSpec t, bool active) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 94,
            decoration: BoxDecoration(
              color: c.page,
              border: Border.all(
                color: active ? c.accent : c.sidebarLine,
                width: active ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                BoxShadow(
                  color: c.shadow.withValues(alpha: active ? 0.22 : 0.12),
                  blurRadius: active ? 10 : 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(9, 9, 9, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final w in t.lines)
                  Container(
                    height: 2.4,
                    width: 54 * w,
                    margin: const EdgeInsets.only(bottom: 3.6),
                    color: c.pageText.withValues(alpha: 0.30),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${t.page}',
            style: T.numSm.copyWith(
              color: active ? c.accent : c.textTertiary,
              fontWeight: active ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class TocPane extends StatelessWidget {
  const TocPane({super.key, required this.c, required this.activePage});

  final InkColors c;
  final int activePage;

  @override
  Widget build(BuildContext context) {
    TocEntry? active;
    for (final e in MockDoc.toc) {
      if (e.page <= activePage) active = e;
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(6, 8, 6, 16),
      children: [for (final e in MockDoc.toc) _row(e, identical(e, active))],
    );
  }

  Widget _row(TocEntry e, bool active) {
    return Container(
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      padding: EdgeInsets.only(left: 8.0 + e.depth * 14, right: 8),
      decoration: BoxDecoration(
        color: active ? c.accentSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              e.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: T.ui12.copyWith(
                color: active ? c.accent : c.textSecondary,
                fontWeight: e.depth == 0 ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${e.page}',
            style: T.numSm.copyWith(color: active ? c.accent : c.textTertiary),
          ),
        ],
      ),
    );
  }
}

class SearchPane extends StatelessWidget {
  const SearchPane({super.key, required this.c, required this.query});

  final InkColors c;
  final String query;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      children: [
        Row(
          children: [
            Text(
              query,
              style: T.ui12.copyWith(
                color: c.text,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 6),
            Text('3 个结果', style: T.ui11.copyWith(color: c.textTertiary)),
          ],
        ),
        const SizedBox(height: 10),
        for (var i = 0; i < MockDoc.hits.length; i++)
          _hit(MockDoc.hits[i], i == 0),
      ],
    );
  }

  Widget _hit(SearchHit h, bool active) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(10, 9, 10, 10),
      decoration: BoxDecoration(
        color: active ? c.surface : Colors.transparent,
        border: Border.all(
          color: active ? c.accent.withValues(alpha: 0.45) : c.sidebarLine,
        ),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: c.accentSoft,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(
                  'p.${h.page}',
                  style: T.numSm.copyWith(color: c.accent, fontSize: 9.5),
                ),
              ),
              const Spacer(),
              if (active)
                Text(
                  '当前',
                  style: T.ui11.copyWith(color: c.textTertiary, fontSize: 10),
                ),
            ],
          ),
          const SizedBox(height: 6),
          RichText(
            maxLines: 3,
            text: TextSpan(
              style: T.ui12.copyWith(
                color: c.textSecondary,
                height: 1.55,
                fontSize: 11.5,
              ),
              children: [
                TextSpan(text: h.before),
                TextSpan(
                  text: h.match,
                  style: TextStyle(
                    backgroundColor: c.hit.withValues(alpha: 0.75),
                    color: c.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: h.after),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// Document page
/// ---------------------------------------------------------------------------

class DocPage extends StatelessWidget {
  const DocPage({
    super.key,
    required this.width,
    required this.pageNo,
    this.highlights = const [],
    this.cd = InkColors.light,
    this.showShadow = true,
  });

  final double width;
  final int pageNo;
  final List<String> highlights;
  final InkColors cd;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final height = width * 297 / 210;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: cd.page,
        borderRadius: BorderRadius.circular(M.pageRadius),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: const Color(0xFF000000).withValues(alpha: 0.18),
                  blurRadius: 26,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: const Color(0xFF000000).withValues(alpha: 0.08),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(M.pageRadius),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  width * 0.080,
                  width * 0.058,
                  width * 0.080,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _kickerRow(),
                    SizedBox(height: width * 0.028),
                    Text(
                      MockDoc.title,
                      style: T.docTitle.copyWith(
                        color: cd.pageText,
                        fontWeight: FontWeight.w700,
                        fontSize: 19.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      MockDoc.authors,
                      style: T.docAuthor.copyWith(
                        color: cd.pageText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      MockDoc.affiliation,
                      style: T.docAuthor.copyWith(color: cd.pageMuted),
                    ),
                    SizedBox(height: width * 0.026),
                    _abstract(),
                    SizedBox(height: width * 0.030),
                    ..._body(),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(width * 0.080, 8, width * 0.080, 13),
              child: Row(
                children: [
                  Text(
                    MockDoc.kicker,
                    style: T.docKicker.copyWith(
                      color: cd.pageMuted,
                      fontSize: 6.8,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$pageNo',
                    style: T.docPageNo.copyWith(color: cd.pageMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kickerRow() {
    return Row(
      children: [
        Container(width: 3, height: 9, color: cd.accentForPage),
        const SizedBox(width: 6),
        Text(MockDoc.kicker, style: T.docKicker.copyWith(color: cd.pageMuted)),
      ],
    );
  }

  Widget _abstract() {
    return Container(
      padding: const EdgeInsets.fromLTRB(11, 8, 11, 9),
      decoration: const BoxDecoration(
        color: Color(0xFFF8F7F3),
        border: Border(left: BorderSide(color: Color(0xFF2F6FED), width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            MockDoc.abstractLabel,
            style: T.docLabel.copyWith(
              color: const Color(0xFF6C675F),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          _rich(
            MockDoc.abstract,
            style: T.docBody.copyWith(
              fontSize: 9.1,
              height: 1.72,
              color: const Color(0xFF3A3733),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _body() {
    final out = <Widget>[];
    // Page 12 of the document: the conclusion starts on a later page.
    for (var i = 0; i < MockDoc.sections.length - 1; i++) {
      final s = MockDoc.sections[i];
      out.add(
        Padding(
          padding: const EdgeInsets.only(top: 5, bottom: 3),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              if (s.number != null) ...[
                Text(
                  s.number!,
                  style: T.docHeading.copyWith(
                    color: cd.accentForPage,
                    fontWeight: FontWeight.w700,
                    fontSize: 10.2,
                  ),
                ),
                const SizedBox(width: 7),
              ],
              Text(
                s.title,
                style: T.docHeading.copyWith(
                  color: cd.pageText,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      );
      for (final p in s.paragraphs) {
        out.add(
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: _rich(
              p,
              style: T.docBody.copyWith(color: const Color(0xFF2B2925)),
            ),
          ),
        );
      }
      if (s.number == '3.2') {
        out.add(const SizedBox(height: 8));
        out.add(_figure());
        out.add(const SizedBox(height: 3));
        out.add(
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: T.docCaption.copyWith(color: cd.pageMuted, fontSize: 8.2),
              children: const [
                TextSpan(
                  text: '图 1：',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: '三阶段管线的数据流。虚线表示可取消路径。'),
              ],
            ),
          ),
        );
      }
    }
    return out;
  }

  Widget _figure() {
    Widget box(String label, {bool accent = false}) => Container(
      width: 96,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: accent ? const Color(0xFFEFF4FF) : const Color(0xFFF6F5F1),
        border: Border.all(
          color: accent ? const Color(0xFFB9CCF5) : const Color(0xFFD9D5CC),
          width: accent ? 1 : 0.8,
        ),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        label,
        style: T.ui11.copyWith(fontSize: 8.6, color: const Color(0xFF4A463F)),
      ),
    );

    return Container(
      height: 92,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE7E3DB), width: 0.8),
        color: const Color(0xFFFCFBF8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          box('解析 · 按页'),
          _arrow(),
          box('显示列表', accent: true),
          _arrow(),
          box('GPU 光栅'),
        ],
      ),
    );
  }

  Widget _arrow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.arrow_forward, size: 10, color: Color(0xFF8A857C)),
          const SizedBox(height: 2),
          Container(width: 16, height: 1, color: const Color(0xFF8A857C)),
        ],
      ),
    );
  }

  RichText _rich(String text, {required TextStyle style}) {
    final children = <TextSpan>[];
    var rest = text;
    while (true) {
      var best = -1;
      var bestWord = '';
      for (final w in highlights) {
        final idx = rest.indexOf(w);
        if (idx >= 0 && (best < 0 || idx < best)) {
          best = idx;
          bestWord = w;
        }
      }
      if (best < 0) {
        children.add(TextSpan(text: rest));
        break;
      }
      if (best > 0) children.add(TextSpan(text: rest.substring(0, best)));
      children.add(
        TextSpan(
          text: bestWord,
          style: TextStyle(
            backgroundColor: cd.hit.withValues(alpha: 0.85),
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1F1D1A),
          ),
        ),
      );
      rest = rest.substring(best + bestWord.length);
    }
    return RichText(
      text: TextSpan(style: style, children: children),
    );
  }
}

extension on InkColors {
  /// Accent that reads correctly on a white page even in dark mode.
  Color get accentForPage => const Color(0xFF2F6FED);
}
