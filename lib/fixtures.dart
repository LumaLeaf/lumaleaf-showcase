/// Mock content for the design review. Replace with the PDF session model
/// once the native view ABI lands.
library;

class DocParagraph {
  final String text;
  const DocParagraph(this.text);
}

class DocSection {
  final String? number;
  final String title;
  final List<String> paragraphs;
  const DocSection({
    this.number,
    required this.title,
    required this.paragraphs,
  });
}

class ThumbSpec {
  final int page;
  final List<double> lines;
  const ThumbSpec(this.page, this.lines);
}

class TocEntry {
  final int depth;
  final String title;
  final int page;
  const TocEntry(this.depth, this.title, this.page);
}

class SearchHit {
  final int page;
  final String before;
  final String match;
  final String after;
  const SearchHit(this.page, this.before, this.match, this.after);
}

class RecentDoc {
  final String name;
  final String path;
  final int pages;
  final String opened;
  final double progress;
  const RecentDoc(this.name, this.path, this.pages, this.opened, this.progress);
}

class MockDoc {
  static const kicker = 'QUIREWISE TECHNICAL REPORT · QW-TR-2026-04';
  static const title = '低延迟 PDF 阅读器的渲染管线';
  static const authors = '林知远 · 陈砚';
  static const affiliation = '文档系统实验室 · 2026 年 4 月';
  static const abstractLabel = '摘  要';
  static const abstract =
      '桌面阅读器的体验由三个相互冲突的目标决定：首屏延迟、缩放清晰度与常驻内存。本文给出以页面显示列表为中心的管线设计：解析层按页惰性打开，渲染层把矢量与文字交给 GPU，位图只作为复杂页面的回退。我们在 1 GB、5 000 页的语料上验证了该结构。';

  static const sections = <DocSection>[
    DocSection(
      number: '1',
      title: '引言',
      paragraphs: [
        '常见的 PDF 阅读器在打开大文件时会一次性解析交叉引用表与全部对象流，首屏延迟随文件体积线性增长。当用户在文件管理器中双击一个 400 MB 的技术手册时，白屏时间往往超过三秒。',
        '我们把“第一页可见”作为唯一的北极星指标：只要能在一次垂直同步内画出第一页，其余页面都可以在滚动过程中按需生成。为此，管线被拆成三个可以独立取消的阶段。',
      ],
    ),
    DocSection(
      number: '2',
      title: '相关工作',
      paragraphs: [
        'MuPDF 与 PDF.js 都采用“解析—显示列表—光栅”的三段式结构，区别在于显示列表的粒度与缓存位置：前者把显示列表放在原生层，后者交给浏览器的 2D 画布。',
      ],
    ),
    DocSection(
      number: '3',
      title: '管线结构',
      paragraphs: [
        '页面句柄持有文件映射与惰性对象表，打开成本与页数无关。页信息（MediaBox、CropBox、旋转角）在首次访问时解析并缓存，之后的读取只做偏移定位。',
      ],
    ),
    DocSection(
      number: '3.2',
      title: '光栅回退',
      paragraphs: [
        '透明组、图案填充与超过二十万段的路径会回退到位图块。回退不是失败，而是一种有预算的降级：单页像素上限与解码内存都在句柄级配置。',
      ],
    ),
    DocSection(
      number: '4',
      title: '实验结果',
      paragraphs: ['在 Windows 11 上，600 页论文合集首屏 210 ms；1 GB 扫描件稳态内存 640 MB。'],
    ),
    DocSection(
      number: '5',
      title: '结论',
      paragraphs: [
        '把“打开”与“渲染”解耦，是同时满足延迟与内存的关键。显示列表既是渲染输入，也是文本选择层的坐标来源，这使搜索高亮与页面绘制共享同一套几何。',
      ],
    ),
  ];

  static const tabs = <String>[
    '渲染管线设计.pdf',
    'ISO 32000-2 摘要.pdf',
    '扫描件-合同.pdf',
  ];

  static const toc = <TocEntry>[
    TocEntry(0, '摘要', 11),
    TocEntry(0, '1  引言', 12),
    TocEntry(1, '1.1  首屏延迟', 12),
    TocEntry(1, '1.2  内存预算', 13),
    TocEntry(0, '2  相关工作', 14),
    TocEntry(0, '3  管线结构', 16),
    TocEntry(1, '3.1  页面句柄', 16),
    TocEntry(1, '3.2  光栅回退', 18),
    TocEntry(0, '4  实验结果', 21),
    TocEntry(0, '5  结论', 24),
    TocEntry(0, '参考文献', 25),
  ];

  static const hits = <SearchHit>[
    SearchHit(12, '页面句柄持有文件映射，', '显示列表', '在第 3 阶段生成。'),
    SearchHit(16, '把', '显示列表', '放在原生层，光栅只发生在滚动停止之后。'),
    SearchHit(23, '序列化', '显示列表', '的开销与页面复杂度线性相关。'),
  ];

  static const recents = <RecentDoc>[
    RecentDoc(
      '渲染管线设计.pdf',
      r'Samples/render-pipeline.pdf',
      148,
      '12 分钟前',
      0.08,
    ),
    RecentDoc(
      'Rust 程序设计语言（第 2 版）.pdf',
      r'Samples/rust-2e.pdf',
      612,
      '昨天',
      0.42,
    ),
    RecentDoc('城市植物图鉴.pdf', r'Samples/flora.pdf', 34, '3 天前', 1),
    RecentDoc(
      'ISO 32000-2 摘要.pdf',
      r'Samples/iso-32000-2.pdf',
      96,
      '上周',
      0.15,
    ),
    RecentDoc('地图集.pdf', r'Samples/atlas.pdf', 21, '上周', 0.62),
  ];

  static const thumbs = <ThumbSpec>[
    ThumbSpec(9, [0.9, 0.92, 0.86, 0.6, 0.88, 0.9, 0.5]),
    ThumbSpec(10, [0.88, 0.9, 0.84, 0.9, 0.55]),
    ThumbSpec(11, [0.92, 0.6, 0.9, 0.86, 0.9, 0.72]),
    ThumbSpec(12, [0.9, 0.92, 0.6, 0.88, 0.9, 0.86, 0.9, 0.4]),
    ThumbSpec(13, [0.86, 0.9, 0.9, 0.62, 0.88]),
    ThumbSpec(14, [0.9, 0.88, 0.9, 0.9, 0.7]),
    ThumbSpec(15, [0.92, 0.9, 0.58, 0.86, 0.9]),
    ThumbSpec(16, [0.88, 0.9, 0.92, 0.6, 0.9, 0.84]),
  ];
}
