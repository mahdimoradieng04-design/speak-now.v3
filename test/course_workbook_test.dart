import 'package:flutter_test/flutter_test.dart';
import 'package:speak_now_exam_coach/data/course_plan.dart';
import 'package:speak_now_exam_coach/data/oxford_units.dart';
import 'package:speak_now_exam_coach/data/workbook_data.dart';
import 'package:speak_now_exam_coach/data/workbook_models.dart';

void main() {
  test('study plan keeps all 32 lessons exactly once and ends with exams', () {
    final plan = buildStudyPlan();
    final ids = plan.where((s) => !s.comprehensive).expand((s) => s.lessonIds).toList();
    expect(ids.toSet().length, 32);
    expect(ids.length, 32);
    expect(plan.where((s) => s.partExam).length, 2);
    expect(plan.last.comprehensive, isTrue);
    expect(plan.map((s) => s.id).toSet().length, plan.length);
  });

  test('workbook data parses for lessons 1-17 with valid answer kinds', () {
    final wb = workbookLessons();
    expect(wb.map((w) => w.number).toList(), List.generate(17, (i) => i + 1));
    for (final w in wb) {
      expect(w.vocab, isNotEmpty);
      expect(w.sections, isNotEmpty);
      for (final s in w.sections) {
        for (final p in s.parts) {
          for (final i in p.items) {
            if (i.kind == 'o') continue;
            expect(i.answers, isNotEmpty, reason: '${w.number} ${s.name} ${p.title} ${i.label}');
            if (i.kind == 'f') expect(['T', 'F'], contains(i.answers.first));
          }
        }
      }
    }
  });

  test('answer checking accepts alternatives and ignores case and punctuation', () {
    const item = WbItem('t', '1', ['OK. Good night.', 'Good night'], '');
    expect(wbCorrect(item, 'ok, good night'), isTrue);
    expect(wbCorrect(item, 'GOOD NIGHT!'), isTrue);
    expect(wbCorrect(item, 'Goodbye'), isFalse);
    expect(wbCorrect(item, ''), isFalse);
  });

  test('Oxford units 1-50 are listed in order', () {
    expect(oxfordUnits.length, 50);
    for (var i = 0; i < 50; i++) {
      expect(oxfordUnits[i].number, i + 1);
    }
    expect(oxfordUnits[0].title, 'Classroom vocabulary');
    expect(oxfordUnits[49].title, 'In a café');
  });
}
