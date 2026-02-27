import 'package:provider/provider.dart';
import 'package:quiz/models/quiz.model.dart';
import 'package:flutter/material.dart';
import 'package:quiz/services/quiz.service.dart';

class QuizState extends ChangeNotifier {
  static QuizState of(BuildContext context) {
    return Provider.of<QuizState>(context, listen: false);
  }

  List<Quiz> quizzes = [];
  Quiz? _view;
  bool isLoading = false;

  QuizState() {
    loadQuizzes();
  }

  Quiz? get view => _view;

  void setView(Quiz quiz) {
    _view = quiz;
    notifyListeners();
  }

  Future<void> addQuiz(Quiz quiz) async {
    quizzes = [quiz, ...quizzes];
    notifyListeners();
  }

  Future<void> updateQuiz(Quiz quiz) async {
    final index = quizzes.indexWhere((q) => q.id == quiz.id);
    if (index != -1) {
      quizzes[index] =
          quiz; // Dangerous: This mutates the list directly. Consider creating a new list instead.

      _view = quiz;
      quizzes = [...quizzes];
      notifyListeners();
    }
  }

  Future<void> loadQuizzes() async {
    isLoading = true;
    notifyListeners();

    quizzes = await QuizService.instance.listQuizzes();

    isLoading = false;
    notifyListeners();
  }
}
