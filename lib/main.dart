import 'package:flutter/material.dart';
import 'package:quiz/router.dart';
import 'package:provider/provider.dart';
import 'package:quiz/states/quiz.state.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => QuizState(), child: const QuizApp()),
  );
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: router);
  }
}
