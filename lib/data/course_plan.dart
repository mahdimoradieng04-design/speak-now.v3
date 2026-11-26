/// Two-lesson study sessions. All 32 Student Book lessons are kept; no lesson
/// is invented. The last session of each part adds the part review + exam.
class StudySession {
  final int part; // 1, 2, or 3 (= comprehensive)
  final int index; // 1-based inside the part
  final List<int> lessonIds;
  final bool partExam;
  final bool comprehensive;
  const StudySession({
    required this.part,
    required this.index,
    required this.lessonIds,
    this.partExam = false,
    this.comprehensive = false,
  });

  String get id => comprehensive ? 'final' : 'p${part}s$index';

  /// Lessons covered by the review/exam of this session.
  List<int> get examLessonIds {
    if (comprehensive) return List.generate(32, (i) => i + 1);
    if (partExam) {
      return part == 1 ? List.generate(17, (i) => i + 1) : List.generate(15, (i) => i + 18);
    }
    return lessonIds;
  }

  int get examQuestions => comprehensive ? 15 : (partExam ? 12 : 6);
}

List<StudySession> buildStudyPlan() {
  final out = <StudySession>[];
  for (var a = 1; a <= 15; a += 2) {
    out.add(StudySession(part: 1, index: out.length + 1, lessonIds: [a, a + 1]));
  }
  out.add(StudySession(part: 1, index: out.length + 1, lessonIds: const [17], partExam: true));
  var i = 0;
  for (var a = 18; a <= 30; a += 2) {
    i++;
    out.add(StudySession(part: 2, index: i, lessonIds: [a, a + 1]));
  }
  out.add(StudySession(part: 2, index: i + 1, lessonIds: const [32], partExam: true));
  out.add(StudySession(
    part: 3,
    index: 1,
    lessonIds: List.generate(32, (k) => k + 1),
    comprehensive: true,
  ));
  return out;
}
