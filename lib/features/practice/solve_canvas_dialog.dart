import "package:flutter/material.dart";
import "package:signature/signature.dart";

class SolveCanvasDialog extends StatefulWidget {
  const SolveCanvasDialog({required this.problemId, super.key});

  final String problemId;

  @override
  State<SolveCanvasDialog> createState() => _SolveCanvasDialogState();
}

class _SolveCanvasDialogState extends State<SolveCanvasDialog> {
  late final SignatureController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black87,
      exportBackgroundColor: Colors.white,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("문제 풀이 메모"),
      content: SizedBox(
        width: 320,
        height: 260,
        child: Container(
          color: Colors.white,
          child: Signature(controller: _controller),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => _controller.clear(),
          child: const Text("전체 지우기"),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("닫기"),
        ),
      ],
    );
  }
}
