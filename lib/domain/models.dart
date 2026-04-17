class CurriculumUnit {
  const CurriculumUnit({
    required this.grade,
    required this.semester,
    required this.domain,
    required this.unitName,
    required this.achievementSummary,
    required this.appLevelRefs,
    required this.allowedQuestionTypes,
    required this.operandsRange,
    required this.difficultyLevels,
  });

  final int grade;
  final int semester;
  final String domain;
  final String unitName;
  final String achievementSummary;
  final List<String> appLevelRefs;
  final List<String> allowedQuestionTypes;
  final List<int> operandsRange;
  final List<String> difficultyLevels;

  factory CurriculumUnit.fromJson(Map<String, dynamic> json) {
    return CurriculumUnit(
      grade: json["grade"] as int,
      semester: json["semester"] as int,
      domain: json["domain"] as String,
      unitName: json["unit_name"] as String,
      achievementSummary: json["achievement_summary"] as String,
      appLevelRefs: List<String>.from(json["app_level_refs"] as List),
      allowedQuestionTypes: List<String>.from(json["allowed_question_types"] as List),
      operandsRange: List<int>.from(json["operands_range"] as List),
      difficultyLevels: List<String>.from(json["difficulty_levels"] as List),
    );
  }
}

class ProblemItem {
  const ProblemItem({
    required this.id,
    required this.grade,
    required this.semester,
    required this.unit,
    required this.level,
    required this.questionType,
    required this.expression,
    required this.answer,
    required this.metadata,
  });

  final String id;
  final int grade;
  final int semester;
  final String unit;
  final String level;
  final String questionType;
  final String expression;
  final String answer;
  final Map<String, dynamic> metadata;
}

class StudyRecord {
  const StudyRecord({
    required this.id,
    required this.dateIso,
    required this.grade,
    required this.semester,
    required this.unitName,
    required this.totalCount,
    required this.correctCount,
    required this.wrongProblemIds,
  });

  final String id;
  final String dateIso;
  final int grade;
  final int semester;
  final String unitName;
  final int totalCount;
  final int correctCount;
  final List<String> wrongProblemIds;

  Map<String, dynamic> toJson() => {
        "id": id,
        "dateIso": dateIso,
        "grade": grade,
        "semester": semester,
        "unitName": unitName,
        "totalCount": totalCount,
        "correctCount": correctCount,
        "wrongProblemIds": wrongProblemIds,
      };

  factory StudyRecord.fromJson(Map<dynamic, dynamic> json) => StudyRecord(
        id: json["id"] as String,
        dateIso: json["dateIso"] as String,
        grade: json["grade"] as int,
        semester: json["semester"] as int,
        unitName: json["unitName"] as String,
        totalCount: json["totalCount"] as int,
        correctCount: json["correctCount"] as int,
        wrongProblemIds: List<String>.from(json["wrongProblemIds"] as List),
      );
}
