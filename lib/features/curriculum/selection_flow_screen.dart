import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../app/providers.dart";
import "../../domain/models.dart";
import "../session/daily_sheet_screen.dart";

class SelectionFlowScreen extends ConsumerWidget {
  const SelectionFlowScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final curriculumAsync = ref.watch(curriculumProvider);
    final session = ref.watch(sessionProvider);
    final notifier = ref.read(sessionProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text("학년 > 학기 > 단원 선택")),
      body: curriculumAsync.when(
        data: (curriculum) {
          final selectedGrade = session.selectedGrade;
          final selectedSemester = session.selectedSemester;
          final gradeItems = List<int>.generate(6, (i) => i + 1);
          final unitItems = _filterUnits(curriculum, selectedGrade, selectedSemester);

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<int>(
                  value: selectedGrade,
                  decoration: const InputDecoration(labelText: "학년 선택"),
                  items: gradeItems
                      .map((g) => DropdownMenuItem(value: g, child: Text("$g학년")))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) notifier.selectGrade(v);
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  value: selectedSemester,
                  decoration: const InputDecoration(labelText: "학기 선택"),
                  items: const [
                    DropdownMenuItem(value: 1, child: Text("1학기")),
                    DropdownMenuItem(value: 2, child: Text("2학기")),
                  ],
                  onChanged: selectedGrade == null
                      ? null
                      : (v) {
                          if (v != null) notifier.selectSemester(v);
                        },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<CurriculumUnit>(
                  value: session.selectedUnit,
                  decoration: const InputDecoration(labelText: "단원 선택"),
                  items: unitItems
                      .map((u) => DropdownMenuItem(value: u, child: Text(u.unitName)))
                      .toList(),
                  onChanged: selectedSemester == null
                      ? null
                      : (v) {
                          if (v != null) notifier.selectUnit(v);
                        },
                ),
                const Spacer(),
                SizedBox(
                  height: 60,
                  child: FilledButton(
                    onPressed: session.selectedUnit == null
                        ? null
                        : () async {
                            await notifier.generateProblems();
                            if (!context.mounted) return;
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const DailySheetScreen()),
                            );
                          },
                    child: const Text("오늘의 10문제 시작", style: TextStyle(fontSize: 20)),
                  ),
                )
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("데이터 로드 실패: $e")),
      ),
    );
  }

  List<CurriculumUnit> _filterUnits(List<CurriculumUnit> all, int? grade, int? semester) {
    return all
        .where((u) => grade == null || u.grade == grade)
        .where((u) => semester == null || u.semester == semester)
        .toList(growable: false);
  }
}
