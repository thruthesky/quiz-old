import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/screens/question/question.add.screen.dart';
import 'package:quiz/screens/question/question.view.screen.dart';
import 'package:quiz/states/quiz.state.dart';
import 'package:quiz/widgets/quiz/card/quiz.card.dart';
import 'package:quiz/widgets/quiz/empty/quiz.empty.dart';

class HomeScreen extends StatefulWidget {
  static String routeName = "/";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () => QuestionAddScreen.open(context),
        child: const Icon(Icons.add),
      ),
      body: Consumer<QuizState>(
        builder: (context, state, child) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.quizzes.isEmpty) {
            return const QuizEmpty();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.quizzes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final quiz = state.quizzes[index];
              return QuizCard(
                quiz: quiz,
                index: index,
                onTap: () => QuestionViewScreen.push(context, quiz),
              );
            },
          );
        },
      ),
    );
  }
}
