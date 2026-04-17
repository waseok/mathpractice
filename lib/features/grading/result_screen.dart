import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:uuid/uuid.dart";

import "../../app/providers.dart";
import "../../domain/models.dart";
import "../session/daily_sheet_screen.dart";

class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({
    required this.unit,
    required this.problems,
    required this.userAnswers,
    super.key,
  });

  final CurriculumUnit unit;
  final List<ProblemItem> problems;
  final Map<String, String> userAnswers;

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen> {
  late final _GradeResult check;

  @override
  void initState() {
    super.initState();
    check = _grade(widget.problems, widget.userAnswers);
    _saveResult(ref, check);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("채점 결과")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "맞은 개수: ${check.correctCount} / ${widget.problems.length}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (check.wrongItems.isEmpty)
              const Card(child: Padding(padding: EdgeInsets.all(12), child: Text("오늘 학습 완료! 모두 정답입니다.")))
            else
              Expanded(
                child: ListView(
                  children: check.wrongItems
                      .map(
                        (p) => ListTile(
                          title: Text(p.expression),
                          subtitle: Text("내 답: ${widget.userAnswers[p.id] ?? ""} / 정답: ${p.answer}"),
                        ),
                      )
                      .toList(),
                ),
              ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: check.wrongItems.isEmpty
                  ? null
                  : () {
                      ref.read(sessionProvider.notifier).state = ref
                          .read(sessionProvider)
                          .copyWith(problems: check.wrongItems);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const DailySheetScreen()),
                      );
                    },
              child: const Text("오답 다시 풀기"),
            ),
          ],
        ),
      ),
    );
  }

  _GradeResult _grade(List<ProblemItem> items, Map<String, String> answers) {
    final wrong = <ProblemItem>[];
    var correct = 0;
    for (final p in items) {
      final raw = answers[p.id] ?? "";
      final ok = _isCorrect(raw, p.answer);
      if (ok) {
        correct += 1;
      } else {
        wrong.add(p);
      }
    }
    return _GradeResult(correctCount: correct, wrongItems: wrong);
  }

  bool _isCorrect(String input, String answer) {
    if (input.isEmpty) return false;
    final x = num.tryParse(input);
    final y = num.tryParse(answer);
    if (x == null || y == null) return false;
    return (x - y).abs() < 1e-9;
  }

  void _saveResult(WidgetRef ref, _GradeResult result) {
    final ds = ref.read(localDataSourceProvider);
    final record = StudyRecord(
      id: const Uuid().v4(),
      dateIso: DateTime.now().toIso8601String(),
      grade: widget.unit.grade,
      semester: widget.unit.semester,
      unitName: widget.unit.unitName,
      totalCount: widget.problems.length,
      correctCount: result.correctCount,
      wrongProblemIds: result.wrongItems.map((e) => e.id).toList(),
    );
    final fingerprints = widget.problems
        .map((e) => e.metadata["fingerprint"])
        .whereType<String>()
        .toList();
    ds.recordsBox.add({
      ...record.toJson(),
      "fingerprints": fingerprints,
    });

    if (result.wrongItems.isNotEmpty) {
      ds.wrongBox.add({
        "dateIso": DateTime.now().toIso8601String(),
        "unitName": widget.unit.unitName,
        "wrongExpressions": result.wrongItems.map((e) => e.expression).toList(),
      });
    }
  }
}

class _GradeResult {
  const _GradeResult({required this.correctCount, required this.wrongItems});

  final int correctCount;
  final List<ProblemItem> wrongItems;
}
