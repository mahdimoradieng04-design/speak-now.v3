import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/oxford_units.dart';
import '../../shared/widgets/widgets.dart';

/// Oxford Word Skills Elementary, Units 1-50 (titles and pages verified
/// against the uploaded PDF). Unit vocabulary and exercises arrive in batches.
class OxfordScreen extends StatelessWidget {
  const OxfordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      const Card(
        color: AppColors.lightBlue,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Text('عنوان و صفحه‌ی ۵۰ واحد اول Oxford Word Skills Elementary از روی فهرست کتاب شما بررسی شده است. '
              'لغت‌ها با معنی فارسی و تمرین کوتاه هر واحد در دسته‌های بعدی اضافه می‌شوند.'),
        ),
      ),
    ];
    String? module;
    for (final u in oxfordUnits) {
      if (u.module != module) {
        module = u.module;
        children.add(Padding(
          padding: const EdgeInsets.fromLTRB(4, 14, 4, 4),
          child: EnglishText(u.module, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.navy)),
        ));
      }
      children.add(Card(
        child: ListTile(
          leading: CircleAvatar(backgroundColor: AppColors.lightBlue, child: Text('${u.number}', style: const TextStyle(color: AppColors.navy))),
          title: EnglishText(u.title),
          subtitle: Text('صفحه‌ی ${u.page} کتاب  •  لغت و تمرین: به‌زودی'),
        ),
      ));
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Oxford Word Skills (۱ تا ۵۰)')),
      body: ListView(padding: const EdgeInsets.all(10), children: children),
    );
  }
}
