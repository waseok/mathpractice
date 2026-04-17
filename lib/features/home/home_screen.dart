import "package:flutter/material.dart";

import "../curriculum/selection_flow_screen.dart";
import "../history/history_screen.dart";
import "../practice/practice_canvas_screen.dart";

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("하루 한 장 연산")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "오늘도 10문제, 꾸준히!\n학년/학기/단원을 선택해 시작하세요.",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),
            _bigButton(
              context: context,
              title: "오늘의 10문제 시작",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SelectionFlowScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _bigButton(
              context: context,
              title: "연습장",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PracticeCanvasScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _bigButton(
              context: context,
              title: "학습 기록",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bigButton({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 72,
      child: FilledButton(
        onPressed: onTap,
        child: Text(title, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}
