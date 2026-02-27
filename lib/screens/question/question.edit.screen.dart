import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz/models/quiz.model.dart';
import 'package:quiz/widgets/common/page_wrapper.dart';
import 'package:quiz/widgets/quiz/form/quiz.form.dart';

class QuestionEditScreen extends StatefulWidget {
  static String routeName = "/question/edit.php";
  static void open(BuildContext context, Quiz quiz) {
    context.push(routeName, extra: quiz);
  }

  const QuestionEditScreen({super.key, required this.quiz});

  final Quiz quiz;

  @override
  State<QuestionEditScreen> createState() => _QuestionEditScreenState();
}

class _QuestionEditScreenState extends State<QuestionEditScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Question')),
      body: PageWrapper(child: QuizForm(quiz: widget.quiz)),
    );
  }
}
