import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz/models/quiz.model.dart';
import 'package:quiz/screens/home/home.screen.dart';
import 'package:quiz/screens/question/question.add.screen.dart';
import 'package:quiz/screens/question/question.edit.screen.dart';
import 'package:quiz/screens/question/question.view.screen.dart';
import 'package:quiz/states/quiz.state.dart';

final GlobalKey<NavigatorState> globalNavigatorKey =
    GlobalKey<NavigatorState>();
BuildContext get globalContext => globalNavigatorKey.currentContext!;

/// GoRouter
final router = GoRouter(
  navigatorKey: globalNavigatorKey,
  routes: [
    GoRoute(
      path: HomeScreen.routeName,
      name: HomeScreen.routeName,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: QuestionAddScreen.routeName,
      name: QuestionAddScreen.routeName,
      builder: (context, state) => const QuestionAddScreen(),
    ),
    GoRoute(
      path: QuestionViewScreen.routeName,
      name: QuestionViewScreen.routeName,
      builder: (context, state) {
        return QuestionViewScreen(quiz: state.extra as Quiz);
      },
    ),
    GoRoute(
      path: QuestionEditScreen.routeName,
      name: QuestionEditScreen.routeName,
      builder: (context, state) =>
          QuestionEditScreen(quiz: state.extra as Quiz),
    ),
  ],
);
