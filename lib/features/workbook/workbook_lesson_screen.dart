import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../data/workbook_data.dart';
import '../../data/workbook_models.dart';
import '../../shared/widgets/widgets.dart';

class WorkbookLessonScreen extends ConsumerStatefulWidget {
  final int lessonId;
  const WorkbookLessonScreen({super.key, required this.lessonId});
  @override
  ConsumerState<WorkbookLessonScreen> createState() => _WorkbookLessonState();
}

class _WorkbookLessonState extends ConsumerState<WorkbookLessonScreen> {
  bool _review = false; // review mode: show answers + previous results
  bool _onlyWrong = false; // retry mode: only items answered wrongly before
  final Map<String, String> _ans = {};
  final Set<String> _checked = {};
  final Set<String> _revealed = {};
  final Map<String, TextEditingController> _ctrls = {};

  TextEditingController _ctrl(String k) => _ctrls.putIfAbsent(k, () => TextEditingController());

  @override
  void dispose() {
    for (final c in _ctrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _setResult(String key, bool ok) => ref.read(exerciseResultsProvider.notifier).set(key, ok);

  void _check(String key, WbItem it) {
    if ((_ans[key] ?? '').trim().isEmpty) return;
    setState(() => _checked.add(key));
    _setResult(key, wbCorrect(it, _ans[key]));
  }

  void _retry(String key) {
    setState(() {
      _checked.remove(key);
      _revealed.remove(key);
      _ans.remove(key);
      _ctrl(key).clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final found = workbookLessons().where((w) => w.number == widget.lessonId).toList();
    final lesson = ref.watch(lessonsProvider).firstWhere((l) => l.id == widget.lessonId);
    final results = ref.watch(exerciseResultsProvider);
    if (found.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('کتاب کار — درس ${widget.lessonId}')),
        body: const Center(child: Text('جواب‌های این درس هنوز اضافه نشده است.')),
      );
    }
    final d = found.first;

    return Scaffold(
      appBar: AppBar(title: Text('کتاب کار — درس ${d.number}'), actions: [
        IconButton(
          icon: Icon(_review ? Icons.edit : Icons.visibility),
          tooltip: _review ? 'حالت تمرین' : 'حالت مرور (نمایش پاسخ‌ها)',
          onPressed: () => setState(() => _review = !_review),
        ),
        IconButton(
          icon: Icon(Icons.replay_circle_filled, color: _onlyWrong ? AppColors.orange : Colors.white),
          tooltip: 'فقط اشتباه‌های قبلی',
          onPressed: () => setState(() => _onlyWrong = !_onlyWrong),
        ),
      ]),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        Card(
          color: AppColors.navy,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              EnglishText('Lesson ${d.number}: ${lesson.title}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('${d.theme}  •  ${wbStatusFa(d.status)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              Text(_review ? 'حالت مرور: پاسخ‌ها نمایش داده می‌شود' : 'حالت تمرین: ابتدا پاسخ بدهید', style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ]),
          ),
        ),
        if (d.vocab.isNotEmpty) _vocabCard(d),
        for (final s in d.sections) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 14, 4, 4),
            child: Text('${s.name} — صفحه‌ی ${s.page} کتاب کار',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.navy)),
          ),
          for (final p in s.parts) _part(d, s, p, results),
        ],
      ]),
    );
  }

  Widget _vocabCard(WbLesson d) {
    final tts = ref.read(ttsProvider);
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: ExpansionTile(
        title: Text('واژگان درس (${d.vocab.length})', style: const TextStyle(fontWeight: FontWeight.bold)),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        children: [
          for (final v in d.vocab)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: IconButton(
                icon: const Icon(Icons.volume_up, color: AppColors.navy),
                onPressed: () async {
                  final s = ref.read(settingsProvider);
                  await tts.configure(s.voiceName, s.voiceLocale, s.speechRate);
                  await tts.speak(v.en);
                },
              ),
              title: EnglishText(v.en, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(v.fa),
            ),
        ],
      ),
    );
  }

  Widget _part(WbLesson d, WbSection s, WbPart p, Map<String, bool> results) {
    final items = p.items.where((i) {
      if (!_onlyWrong) return true;
      return results[wbKey(d.number, s.name, p.title, i.label)] == false;
    }).toList();
    if (items.isEmpty) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          EnglishText(p.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          if (p.instruction.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 2, bottom: 4), child: Text(p.instruction, style: const TextStyle(color: Colors.black54))),
          if (p.status != d.status)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text('وضعیت: ${wbStatusFa(p.status)}', style: const TextStyle(color: AppColors.orange, fontSize: 12)),
            ),
          const Divider(),
          for (final it in items) _item(d, s, p, it, results),
        ]),
      ),
    );
  }

  Widget _item(WbLesson d, WbSection s, WbPart p, WbItem it, Map<String, bool> results) {
    final key = wbKey(d.number, s.name, p.title, it.label);
    final checked = _checked.contains(key);
    final last = results[key];
    final show = _review || _revealed.contains(key);
    final ok = checked && wbCorrect(it, _ans[key]);

    Widget? input;
    if (it.kind == 't') {
      input = Directionality(
        textDirection: TextDirection.ltr,
        child: TextField(
          controller: _ctrl(key),
          enabled: !checked && !_review,
          decoration: const InputDecoration(isDense: true, border: OutlineInputBorder(), filled: true, fillColor: Colors.white, hintText: 'Your answer'),
          onChanged: (v) => _ans[key] = v,
          onSubmitted: (_) => _check(key, it),
        ),
      );
    } else if (it.options.isNotEmpty) {
      input = Wrap(spacing: 8, children: [
        for (final o in it.options)
          ChoiceChip(
            label: Text(o),
            selected: _ans[key] == o,
            onSelected: (checked || _review) ? null : (_) => setState(() => _ans[key] = o),
          ),
      ]);
    }

    final buttons = <Widget>[];
    if (it.isAuto && !checked && !_review) {
      buttons.add(FilledButton(
        onPressed: (_ans[key] ?? '').trim().isEmpty ? null : () => _check(key, it),
        child: const Text('بررسی'),
      ));
    }
    if (!show && !_review) {
      buttons.add(OutlinedButton(
        onPressed: () => setState(() => _revealed.add(key)),
        child: Text(it.kind == 'o' ? 'نمونه‌ی پاسخ' : 'نمایش پاسخ'),
      ));
    }
    if (it.kind == 's' && show && !_review) {
      buttons.add(TextButton(onPressed: () => _setResult(key, true), child: const Text('درست بود')));
      buttons.add(TextButton(onPressed: () => _setResult(key, false), child: const Text('اشتباه بود')));
    }
    if (checked || (_revealed.contains(key) && !_review)) {
      buttons.add(TextButton(onPressed: () => _retry(key), child: const Text('تلاش دوباره')));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: EnglishText(it.label, style: const TextStyle(fontWeight: FontWeight.w600))),
          if (last != null)
            Icon(last ? Icons.check_circle : Icons.cancel, size: 20, color: last ? AppColors.green : AppColors.orange),
        ]),
        if (input != null) Padding(padding: const EdgeInsets.only(top: 4), child: input),
        if (checked)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(ok ? 'درست است!' : 'نادرست', style: TextStyle(fontWeight: FontWeight.bold, color: ok ? AppColors.green : AppColors.orange)),
          ),
        if ((show || (checked && !ok)) && it.kind != 'o') ...[
          const SizedBox(height: 4),
          const Text('پاسخ درست:', style: TextStyle(fontWeight: FontWeight.bold)),
          EnglishText(wbAnswerText(it), style: const TextStyle(color: AppColors.green, fontSize: 15)),
        ],
        if ((show || (checked && !ok)) && it.note.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: it.kind == 'o' ? EnglishText(it.note) : Text(it.note),
          ),
        if (buttons.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 4), child: Wrap(spacing: 6, runSpacing: 2, children: buttons)),
        const Divider(),
      ]),
    );
  }
}
