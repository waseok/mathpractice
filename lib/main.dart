import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "app/providers.dart";
import "features/home/home_screen.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final container = ProviderContainer();
  await container.read(localDataSourceProvider).init();
  runApp(UncontrolledProviderScope(container: container, child: const MathPracticeApp()));
}

class MathPracticeApp extends StatelessWidget {
  const MathPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "하루 한 장 연산",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
