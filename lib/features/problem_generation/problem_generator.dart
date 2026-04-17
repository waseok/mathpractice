import "dart:math";

import "package:uuid/uuid.dart";

import "../../domain/models.dart";

class ProblemGenerator {
  ProblemGenerator({Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final Uuid _uuid;

  List<ProblemItem> generateDaily({
    required CurriculumUnit unit,
    required String difficulty,
    required Set<String> recentFingerprints,
    int count = 10,
    int? seed,
  }) {
    final rnd = Random(seed ?? DateTime.now().millisecondsSinceEpoch);
    final problems = <ProblemItem>[];
    final usedPatterns = <String, int>{};
    var guard = 0;

    while (problems.length < count && guard < 300) {
      guard += 1;
      final phase = _phaseForIndex(problems.length);
      final expressionData = _nextExpression(unit, rnd, phase, difficulty);
      final fingerprint = expressionData.$3;

      if (recentFingerprints.contains(fingerprint)) {
        continue;
      }

      final patternCount = usedPatterns[expressionData.$2] ?? 0;
      if (patternCount >= 3) {
        continue;
      }

      usedPatterns[expressionData.$2] = patternCount + 1;
      problems.add(
        ProblemItem(
          id: _uuid.v4(),
          grade: unit.grade,
          semester: unit.semester,
          unit: unit.unitName,
          level: phase,
          questionType: "short_answer",
          expression: expressionData.$1,
          answer: expressionData.$4,
          metadata: {
            "phase": phase,
            "fingerprint": fingerprint,
            "difficulty": difficulty,
          },
        ),
      );
    }

    return problems;
  }

  String _phaseForIndex(int index) {
    if (index < 4) return "easy";
    if (index < 8) return "normal";
    return "hard";
  }

  (String, String, String, String) _nextExpression(
    CurriculumUnit unit,
    Random rnd,
    String phase,
    String difficulty,
  ) {
    final min = unit.operandsRange.first;
    final max = unit.operandsRange.last;
    final isLower = unit.grade <= 2;
    final supportsMultiply = unit.grade >= 2;
    final supportsDivide = unit.grade >= 3;

    final opPool = <String>[
      "+",
      "-",
      if (supportsMultiply) "×",
      if (supportsDivide) "÷",
    ];
    final op = opPool[rnd.nextInt(opPool.length)];

    var a = min + rnd.nextInt(max - min + 1);
    var b = min + rnd.nextInt(max - min + 1);
    if (b == 0 && op == "÷") b = 1;

    // 저학년은 음수 결과를 방지해 교육과정 범위 이탈을 막는다.
    if (isLower && op == "-" && a < b) {
      final t = a;
      a = b;
      b = t;
    }

    if (op == "÷") {
      // 학년 수준을 벗어나지 않도록 나눗셈은 나누어떨어지는 식을 우선 생성한다.
      final q = (1 + rnd.nextInt(9)) * (phase == "hard" ? 2 : 1);
      a = b * q;
    }

    num answer;
    switch (op) {
      case "+":
        answer = a + b;
      case "-":
        answer = a - b;
      case "×":
        answer = a * b;
      case "÷":
        answer = a / b;
      default:
        answer = a + b;
    }

    final expression = "$a $op $b = ?";
    final pattern = "${unit.grade}_${unit.semester}_$op";
    final fingerprint = "$pattern:$a:$b";
    return (expression, pattern, fingerprint, answer.toString());
  }
}
