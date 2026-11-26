import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../data/workbook_data.dart';
import '../../data/workbook_models.dart';

class WorkbookScreen extends ConsumerWidget {
  const WorkbookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessons = ref.watch(lessonsProvider);
    final results = ref.watch(exerciseResultsProvider);
    final data = {for (final w in workbookLessons()) w.number: w};

    Widget header(String t) => Padding(
          padding: const EdgeInsets.fromLTRB(4, 14, 4, 4),
          child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.navy)),
        );

    Widget tile(int id) {
      final l = lessons.firstWhere((x) => x.id == id);
      final w = data[id];
      var total = 0;
      var right = 0;
      if (w != null) {
        for (final s in w.sections) {
          for (final p in s.parts) {
            for (final i in p.items) {
              if (i.kind == 'o') continue;
              total++;
              if (results[wbKey(w.number, s.name, p.title, i.label)] == true) right++;
            }
          }
        }
      }
      final done = total > 0 && right == total;
      return Card(
        child: ListTile(
          enabled: w != null,
          leading: CircleAvatar(
            backgroundColor: done ? AppColors.green : AppColors.lightBlue,
            child: done ? const Icon(Icons.check, color: Colors.white) : Text('$id', style: const TextStyle(color: AppColors.navy)),
          ),
          title: Text('${l.title}  •  ${w?.theme ?? ''}'),
          subtitle: Text(w == null ? 'جواب‌های این درس در دسته‌ی بعدی اضافه می‌شود' : 'درست: $right از $total  •  واژگان: ${w.vocab.length}'),
          trailing: const Icon(Icons.chevron_left),
          onTap: w == null ? null : () => context.push('/workbook/$id'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('کتاب کار Speak Now')),
      body: ListView(padding: const EdgeInsets.all(10), children: [
        const Card(
          color: Color(0xFFFFE9D2),
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text('سؤال‌ها را از خود کتاب کار بخوانید و جواب را اینجا وارد و بررسی کنید؛ متن سؤال‌های کتاب داخل برنامه نیست. '
                'جواب درس‌های ۱ تا ۶ از روی کتاب کار حل شده؛ درس‌های ۷ تا ۱۷ از فایل جواب‌های شماست و هنوز با کتاب تطبیق داده نشده. '
                'جواب‌های «شخصی» فقط نمونه دارند. درس‌های ۱۸ تا ۳۲ در دسته‌ی بعدی می‌آیند.'),
          ),
        ),
        header('ترم ۱ — درس‌های ۱ تا ۱۷'),
        for (var i = 1; i <= 17; i++) tile(i),
        header('ترم ۲ — درس‌های ۱۸ تا ۳۲'),
        for (var i = 18; i <= 32; i++) tile(i),
      ]),
    );
  }
}
