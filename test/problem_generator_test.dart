import "package:flutter_test/flutter_test.dart";
import "package:mathpractice/domain/models.dart";
import "package:mathpractice/features/problem_generation/problem_generator.dart";

void main() {
  test("저학년 뺄셈은 음수 결과를 피한다", () {
    const unit = CurriculumUnit(
      grade: 1,
      semester: 2,
      domain: "수와 연산",
      unitName: "테스트 단원",
      achievementSummary: "테스트",
      appLevelRefs: ["x"],
      allowedQuestionTypes: ["short_answer"],
      operandsRange: [0, 20],
      difficultyLevels: ["easy", "normal", "hard"],
    );

    final generator = ProblemGenerator();
    final items = generator.generateDaily(
      unit: unit,
      difficulty: "normal",
      recentFingerprints: const {},
      count: 30,
      seed: 20260417,
    );

    for (final p in items) {
      if (p.expression.contains("-")) {
        expect(num.parse(p.answer) >= 0, true);
      }
    }
  });
}
