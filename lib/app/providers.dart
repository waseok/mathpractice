import "package:flutter_riverpod/flutter_riverpod.dart";

import "../data/local_data_source.dart";
import "../domain/models.dart";
import "../features/problem_generation/problem_generator.dart";

final localDataSourceProvider = Provider<LocalDataSource>((ref) {
  return LocalDataSource();
});

final curriculumProvider = FutureProvider<List<CurriculumUnit>>((ref) async {
  final ds = ref.read(localDataSourceProvider);
  return ds.loadCurriculum();
});

final generatorProvider = Provider<ProblemGenerator>((ref) {
  return ProblemGenerator();
});

class SessionState {
  const SessionState({
    this.selectedGrade,
    this.selectedSemester,
    this.selectedUnit,
    this.problems = const [],
  });

  final int? selectedGrade;
  final int? selectedSemester;
  final CurriculumUnit? selectedUnit;
  final List<ProblemItem> problems;

  SessionState copyWith({
    int? selectedGrade,
    int? selectedSemester,
    CurriculumUnit? selectedUnit,
    List<ProblemItem>? problems,
  }) {
    return SessionState(
      selectedGrade: selectedGrade ?? this.selectedGrade,
      selectedSemester: selectedSemester ?? this.selectedSemester,
      selectedUnit: selectedUnit ?? this.selectedUnit,
      problems: problems ?? this.problems,
    );
  }
}

class SessionNotifier extends StateNotifier<SessionState> {
  SessionNotifier(this.ref) : super(const SessionState());

  final Ref ref;

  void selectGrade(int grade) {
    state = state.copyWith(
      selectedGrade: grade,
      selectedSemester: null,
      selectedUnit: null,
      problems: const [],
    );
  }

  void selectSemester(int semester) {
    state = state.copyWith(
      selectedSemester: semester,
      selectedUnit: null,
      problems: const [],
    );
  }

  void selectUnit(CurriculumUnit unit) {
    state = state.copyWith(selectedUnit: unit, problems: const []);
  }

  Future<void> generateProblems({String difficulty = "normal"}) async {
    final unit = state.selectedUnit;
    if (unit == null) return;
    final ds = ref.read(localDataSourceProvider);
    final generator = ref.read(generatorProvider);
    final recent = ds.recordsBox.values
        .whereType<Map>()
        .map((e) => e["fingerprints"])
        .whereType<List>()
        .expand((e) => e.cast<String>())
        .toSet();
    final problems = generator.generateDaily(
      unit: unit,
      difficulty: difficulty,
      recentFingerprints: recent,
    );
    state = state.copyWith(problems: problems);
  }
}

final sessionProvider = StateNotifierProvider<SessionNotifier, SessionState>((ref) {
  return SessionNotifier(ref);
});
