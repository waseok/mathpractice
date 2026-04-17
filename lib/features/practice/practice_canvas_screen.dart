import "package:flutter/material.dart";
import "package:signature/signature.dart";

class PracticeCanvasScreen extends StatefulWidget {
  const PracticeCanvasScreen({super.key});

  @override
  State<PracticeCanvasScreen> createState() => _PracticeCanvasScreenState();
}

class _PracticeCanvasScreenState extends State<PracticeCanvasScreen> {
  late final SignatureController _controller;
  var _isEraser = false;

  @override
  void initState() {
    super.initState();
    _controller = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleEraser() {
    setState(() {
      _isEraser = !_isEraser;
      _controller.penColor = _isEraser ? Colors.white : Colors.black;
      _controller.penStrokeWidth = _isEraser ? 18 : 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("자유 연습장")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(border: Border.all(color: Colors.blueGrey)),
              color: Colors.white,
              child: Signature(controller: _controller),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: _toggleEraser,
                    child: Text(_isEraser ? "쓰기 모드" : "지우개"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _controller.clear(),
                    child: const Text("전체 지우기"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
