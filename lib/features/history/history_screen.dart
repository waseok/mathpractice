import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../app/providers.dart";

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final box = ref.read(localDataSourceProvider).recordsBox;
    final rows = box.values.whereType<Map>().toList().reversed.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("학습 기록")),
      body: rows.isEmpty
          ? const Center(child: Text("아직 저장된 기록이 없습니다."))
          : ListView.builder(
              itemCount: rows.length,
              itemBuilder: (context, index) {
                final row = rows[index];
                return ListTile(
                  title: Text("${row["grade"]}학년 ${row["semester"]}학기 · ${row["unitName"]}"),
                  subtitle: Text(
                    "정답 ${row["correctCount"]}/${row["totalCount"]} · ${row["dateIso"]}",
                  ),
                );
              },
            ),
    );
  }
}
