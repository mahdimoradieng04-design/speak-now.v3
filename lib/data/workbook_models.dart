/// Workbook answer-checking data model + a tiny parser for the compact data
/// format used in workbook_data.dart.
///
/// The app does NOT store the workbook's exercise text. Each item only has a
/// label (item number / short key), the expected answer(s), and a note. The
/// student reads the question in the printed or PDF workbook and checks the
/// answer here.
///
/// Item kinds: t = typed answer (auto-check), s = self-check (model answer is
/// shown, the student marks right/wrong), f = True/False, y = tick/cross,
/// sd = Same/Different, o = open/personal (sample answer only).
class WbItem {
  final String kind;
  final String label;
  final List<String> answers;
  final String note;
  const WbItem(this.kind, this.label, this.answers, this.note);

  bool get isAuto => kind == 't' || kind == 'f' || kind == 'y' || kind == 'sd';

  List<String> get options {
    switch (kind) {
      case 'f':
        return const ['T', 'F'];
      case 'y':
        return const ['✓', '✗'];
      case 'sd':
        return const ['S', 'D'];
      default:
        return const [];
    }
  }
}

class WbPart {
  final String title;
  final String instruction;
  final String status; // solved | compiled | inferred
  final List<WbItem> items = [];
  WbPart(this.title, this.instruction, this.status);
}

class WbSection {
  final String name;
  final int page;
  final List<WbPart> parts = [];
  WbSection(this.name, this.page);
}

class WbVocab {
  final String en;
  final String fa;
  const WbVocab(this.en, this.fa);
}

class WbLesson {
  final int number;
  final String theme;
  final String status;
  final List<WbVocab> vocab = [];
  final List<WbSection> sections = [];
  WbLesson(this.number, this.theme, this.status);

  int get itemCount => [for (final s in sections) for (final p in s.parts) p.items.where((i) => i.kind != 'o').length]
      .fold(0, (a, b) => a + b);
}

String wbStatusFa(String s) {
  switch (s) {
    case 'solved':
      return 'حل‌شده از روی کتاب کار';
    case 'inferred':
      return 'حدسی از روی متن (ویدیو لازم است)';
    default:
      return 'از فایل جواب‌های شما؛ با کتاب کار تطبیق داده نشده';
  }
}

String wbKey(int lesson, String section, String part, String label) => 'wb:$lesson|$section|$part|$label';

String _norm(String s) => s
    .toLowerCase()
    .replaceAll('\u2019', "'")
    .replaceAll(RegExp(r'[.!?,]'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

bool wbCorrect(WbItem it, String? given) {
  if (given == null || given.trim().isEmpty) return false;
  final g = _norm(given);
  return it.answers.any((a) => _norm(a) == g);
}

String wbAnswerText(WbItem it) => it.answers.join('   /   ');

List<WbLesson> parseWorkbook(String src) {
  final lessons = <WbLesson>[];
  WbLesson? lesson;
  WbSection? section;
  WbPart? part;
  for (final raw in src.split('\n')) {
    final line = raw.trim();
    if (line.isEmpty || line.startsWith('#')) continue;
    if (line.startsWith('@lesson ')) {
      final f = line.substring(8).split('|').map((e) => e.trim()).toList();
      lesson = WbLesson(int.parse(f[0]), f[1], f[2]);
      lessons.add(lesson);
      section = null;
      part = null;
    } else if (line.startsWith('@section ')) {
      final f = line.substring(9).split('|').map((e) => e.trim()).toList();
      section = WbSection(f[0], int.parse(f[1]));
      lesson!.sections.add(section);
      part = null;
    } else if (line.startsWith('@part ')) {
      final f = line.substring(6).split('|').map((e) => e.trim()).toList();
      part = WbPart(f[0], f.length > 1 ? f[1] : '', f.length > 2 && f[2].isNotEmpty ? f[2] : lesson!.status);
      section!.parts.add(part);
    } else if (line.startsWith('v|')) {
      final f = line.split('|');
      lesson!.vocab.add(WbVocab(f[1].trim(), f[2].trim()));
    } else {
      final f = line.split('|');
      if (f.length < 3 || part == null) continue;
      final answers = f[2].split(';;').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
      part.items.add(WbItem(f[0].trim(), f[1].trim(), answers, f.length > 3 ? f.sublist(3).join('|').trim() : ''));
    }
  }
  return lessons;
}
