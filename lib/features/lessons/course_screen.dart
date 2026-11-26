import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../data/course_plan.dart';
import '../../data/models.dart';

bool _sameIds(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// Student Book course: Part 1 (lessons 1-17), Part 2 (lessons 18-32),
/// two-lesson sessions, each ending with a review + voice exam.
class CourseScreen extends ConsumerWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = buildStudyPlan();
    final lessons = ref.watch(lessonsProvider);
    final sessions = ref.watch(sessionsProvider);
    final minutes = ref.watch(settingsProvider).moduleMinutes;

    bool done(StudySession s) =>
        sessions.any((r) => r.mode == SessionMode.mock && _sameIds(r.lessonIds, s.examLessonIds));

    String titleOf(StudySession s) {
      if (s.comprehensive) return 'امتحان جامع ۳۲ درس';
      final ids = s.lessonIds.join(' و ');
      if (s.partExam) return 'جلسه ${s.index}: درس $ids + مرور و امتحان ترم ${s.part}';
      return 'جلسه ${s.index}: درس $ids';
    }

    String subOf(StudySession s) {
      if (s.comprehensive) return 'حدود ۳۰ دقیقه • همه‌ی درس‌ها';
      final names = s.lessonIds.map((id) => lessons.firstWhere((l) => l.id == id).title).join('  |  ');
      final est = s.partExam ? 12 + s.examQuestions * 2 : minutes;
      return '$names\nحدود $est دقیقه';
    }

    Widget header(String t) => Padding(
          padding: const EdgeInsets.fromLTRB(4, 14, 4, 4),
          child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.navy)),
        );

    Widget tile(StudySession s) => Card(
          child: ListTile(
            isThreeLine: true,
            leading: CircleAvatar(
              backgroundColor: done(s) ? AppColors.green : AppColors.lightBlue,
              child: done(s) ? const Icon(Icons.check, color: Colors.white) : Icon(s.comprehensive || s.partExam ? Icons.school : Icons.menu_book, color: AppColors.navy),
            ),
            title: Text(titleOf(s)),
            subtitle: Directionality(textDirection: TextDirection.ltr, child: Text(subOf(s), textAlign: TextAlign.left)),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => context.push('/module/${s.id}'),
          ),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Speak Now — کتاب درسی')),
      body: ListView(padding: const EdgeInsets.all(10), children: [
        const Card(
          color: AppColors.lightBlue,
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text('۳۲ درس کتاب (عنوان و ترتیب طبق Student Book) در دو ترم و جلسه‌های دو درسی. '
                'هر جلسه با مرور و امتحان صوتی تمام می‌شود. مدت جلسه را در تنظیمات تغییر دهید؛ زمان فقط یک هدف است، نه محدودیت.'),
          ),
        ),
        header('ترم ۱ — درس‌های ۱ تا ۱۷'),
        for (final s in plan.where((p) => p.part == 1)) tile(s),
        header('ترم ۲ — درس‌های ۱۸ تا ۳۲'),
        for (final s in plan.where((p) => p.part == 2)) tile(s),
        header('امتحان نهایی'),
        for (final s in plan.where((p) => p.part == 3)) tile(s),
      ]),
    );
  }
}
