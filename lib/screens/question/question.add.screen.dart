import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz/services/quiz.service.dart';
import 'package:quiz/widgets/common/page_wrapper.dart';
import 'package:quiz/widgets/quiz/form/quiz.form.dart';

class QuestionAddScreen extends StatefulWidget {
  static String routeName = "/question/create.php";
  static void open(BuildContext context) {
    context.push(routeName);
  }

  const QuestionAddScreen({super.key});

  @override
  State<QuestionAddScreen> createState() => _QuestionCreateScreenState();
}

class _QuestionCreateScreenState extends State<QuestionAddScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Question')),
      body: PageWrapper(child: QuizForm()),
    );
  }
}
