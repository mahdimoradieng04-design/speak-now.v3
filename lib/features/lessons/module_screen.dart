import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../data/course_plan.dart';
import '../../data/models.dart';
import '../../data/workbook_data.dart';
import '../../shared/widgets/widgets.dart';

class ModuleScreen extends ConsumerWidget {
  final String sessionId;
  const ModuleScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = buildStudyPlan().firstWhere((p) => p.id == sessionId);
    final lessons = ref.watch(lessonsProvider);
    final minutes = ref.watch(settingsProvider).moduleMinutes;
    final wbNumbers = workbookLessons().map((w) => w.number).toSet();

    final examMin = s.examQuestions * 2;
    final each = s.partExam || s.comprehensive ? 12 : (minutes * 0.35).round();
    final review = s.partExam || s.comprehensive ? examMin : minutes - 2 * each;

    final title = s.comprehensive
        ? 'امتحان جامع ۳۲ درس'
        : (s.partExam ? 'جلسه ${s.index}: درس ${s.lessonIds.join(' و ')} + امتحان ترم ${s.part}' : 'جلسه ${s.index}: درس ${s.lessonIds.join(' و ')}');

    return Scaffold(
      appBar: AppBar(title: const Text('جلسه‌ی مطالعه')),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        Card(
          color: AppColors.navy,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(
                s.comprehensive
                    ? 'برآورد زمان: حدود $examMin دقیقه (امتحان صوتی)'
                    : 'برآورد زمان: هر درس حدود $each دقیقه • مرور و امتحان حدود $review دقیقه',
                style: const TextStyle(color: Colors.white70),
              ),
              const Text('می‌توانید هر مرحله را جدا انجام دهید و بعداً ادامه دهید.', style: TextStyle(color: Colors.white70, fontSize: 12)),
            ]),
          ),
        ),
        if (!s.comprehensive)
          for (final id in s.lessonIds) ...[
            Builder(builder: (c) {
              final l = lessons.firstWhere((x) => x.id == id);
              final hasWb = wbNumbers.contains(id);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    EnglishText('Lesson $id: ${l.title}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(l.topicFa),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 4, children: [
                      FilledButton.icon(
                        onPressed: () => context.push('/lesson/$id'),
                        icon: const Icon(Icons.menu_book),
                        label: const Text('مطالعه و تمرین درس'),
                      ),
                      OutlinedButton.icon(
                        onPressed: hasWb ? () => context.push('/workbook/$id') : null,
                        icon: const Icon(Icons.edit_note),
                        label: Text(hasWb ? 'کتاب کار' : 'کتاب کار (به‌زودی)'),
                      ),
                    ]),
                  ]),
                ),
              );
            }),
          ],
        Card(
          color: const Color(0xFFFFE9D2),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.comprehensive ? 'امتحان صوتی جامع' : (s.partExam ? 'مرور و امتحان صوتی ترم ${s.part}' : 'مرور و امتحان این جلسه'),
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('ممتحن فقط انگلیسی صحبت می‌کند، بدون راهنمایی و بدون ترجمه. ${s.examQuestions} سؤال از درس‌های '
                  '${s.comprehensive ? '۱ تا ۳۲' : (s.partExam ? (s.part == 1 ? '۱ تا ۱۷' : '۱۸ تا ۳۲') : s.lessonIds.join(' و '))}. '
                  'سؤال‌ها تمرین اضافه‌ی برنامه هستند، نه متن رسمی کتاب.'),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: () => context.push('/session',
                    extra: SessionConfig(mode: SessionMode.mock, lessonIds: s.examLessonIds, questionCount: s.examQuestions)),
                icon: const Icon(Icons.mic),
                label: const Text('شروع مرور و امتحان'),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
