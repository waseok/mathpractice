import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../app/providers.dart";
import "../../domain/models.dart";
import "../grading/result_screen.dart";
import "../practice/solve_canvas_dialog.dart";

class DailySheetScreen extends ConsumerStatefulWidget {
  const DailySheetScreen({super.key});

  @override
  ConsumerState<DailySheetScreen> createState() => _DailySheetScreenState();
}

class _DailySheetScreenState extends ConsumerState<DailySheetScreen> {
  final Map<String, TextEditingController> _controllers = {};

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sessionProvider);
    final unit = state.selectedUnit;
    final problems = state.problems;

    if (unit == null || problems.isEmpty) {
      return const Scaffold(body: Center(child: Text("생성된 문제가 없습니다.")));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("오늘의 10문제")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: problems.length + 1,
        itemBuilder: (context, index) {
          if (index == problems.length) {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: SizedBox(
                height: 56,
                child: FilledButton(
                  onPressed: () => _submit(context, unit, problems),
                  child: const Text("제출하기", style: TextStyle(fontSize: 20)),
                ),
              ),
            );
          }

          final p = problems[index];
          final controller = _controllers.putIfAbsent(p.id, TextEditingController.new);
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${index + 1}. ${p.expression}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: false),
                    decoration: const InputDecoration(labelText: "정답 입력"),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => showDialog(
                        context: context,
                        builder: (_) => SolveCanvasDialog(problemId: p.id),
                      ),
                      child: const Text("풀이 공간 열기"),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _submit(BuildContext context, CurriculumUnit unit, List<ProblemItem> problems) async {
    final answers = {
      for (final p in problems) p.id: _controllers[p.id]?.text.trim() ?? "",
    };
    if (!context.mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          unit: unit,
          problems: problems,
          userAnswers: answers,
        ),
      ),
    );
  }
}
