import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz/screens/question/question.view.screen.dart';
import 'package:quiz/services/quiz.service.dart';
import 'package:quiz/states/quiz.state.dart';
import 'package:quiz/models/quiz.model.dart';

class QuizForm extends StatefulWidget {
  const QuizForm({super.key, this.quiz});

  final Quiz? quiz;

  @override
  State<QuizForm> createState() => _QuizFormState();
}

class _QuizFormState extends State<QuizForm> {
  final TextEditingController questionController = TextEditingController();
  final TextEditingController answerController = TextEditingController();
  final TextEditingController option1Controller = TextEditingController();
  final TextEditingController option2Controller = TextEditingController();
  final TextEditingController option3Controller = TextEditingController();
  final TextEditingController option4Controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.quiz != null) {
      questionController.text = widget.quiz!.question;
      answerController.text = widget.quiz!.answer.toString();
      option1Controller.text = widget.quiz!.sample1;
      option2Controller.text = widget.quiz!.sample2;
      option3Controller.text = widget.quiz!.sample3 ?? '';
      option4Controller.text = widget.quiz!.sample4 ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: questionController,
          decoration: const InputDecoration(labelText: 'Question Text'),
        ),
        TextField(
          controller: option1Controller,
          decoration: const InputDecoration(labelText: 'Option 1'),
        ),
        TextField(
          controller: option2Controller,
          decoration: const InputDecoration(labelText: 'Option 2'),
        ),
        TextField(
          controller: option3Controller,
          decoration: const InputDecoration(labelText: 'Option 3'),
        ),
        TextField(
          controller: option4Controller,
          decoration: const InputDecoration(labelText: 'Option 4'),
        ),
        TextField(
          controller: answerController,
          decoration: const InputDecoration(labelText: 'Answer'),
        ),
        ElevatedButton(
          onPressed: () async {
            final Quiz _quiz;
            if (widget.quiz == null) {
              _quiz = await QuizService.instance.addQuiz(
                question: questionController.text,
                answer: int.tryParse(answerController.text) ?? 0,
                sample1: option1Controller.text,
                sample2: option2Controller.text,
                sample3: option3Controller.text.isEmpty
                    ? null
                    : option3Controller.text,
                sample4: option4Controller.text.isEmpty
                    ? null
                    : option4Controller.text,
              );

              if (context.mounted) {
                QuizState.of(context).addQuiz(_quiz);
                QuestionViewScreen.push(context, _quiz);
              }
            } else {
              _quiz = await QuizService.instance.updateQuiz(
                widget.quiz!.id!,
                question: questionController.text,
                answer: int.tryParse(answerController.text) ?? 0,
                sample1: option1Controller.text,
                sample2: option2Controller.text,
                sample3: option3Controller.text.isEmpty
                    ? null
                    : option3Controller.text,
                sample4: option4Controller.text.isEmpty
                    ? null
                    : option4Controller.text,
              );

              if (context.mounted) {
                QuizState.of(context).updateQuiz(_quiz);
                context.pop(QuestionViewScreen.routeName);
              }
            }
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
