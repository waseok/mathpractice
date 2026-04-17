import "dart:convert";

import "package:flutter/services.dart";
import "package:hive_flutter/hive_flutter.dart";

import "../domain/models.dart";

class LocalDataSource {
  static const String recordsBoxName = "study_records";
  static const String wrongBoxName = "wrong_answer_notes";
  static const String settingsBoxName = "app_settings";

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<dynamic>(recordsBoxName);
    await Hive.openBox<dynamic>(wrongBoxName);
    await Hive.openBox<dynamic>(settingsBoxName);
  }

  Future<List<CurriculumUnit>> loadCurriculum() async {
    final raw = await rootBundle.loadString("assets/data/curriculum_map.json");
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => CurriculumUnit.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }

  Box<dynamic> get recordsBox => Hive.box<dynamic>(recordsBoxName);
  Box<dynamic> get wrongBox => Hive.box<dynamic>(wrongBoxName);
  Box<dynamic> get settingsBox => Hive.box<dynamic>(settingsBoxName);
}
