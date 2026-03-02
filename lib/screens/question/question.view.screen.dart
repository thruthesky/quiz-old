import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quiz/models/quiz.model.dart';
import 'package:quiz/screens/question/question.edit.screen.dart';
import 'package:quiz/states/quiz.state.dart';

class QuestionViewScreen extends StatefulWidget {
  static const String routeName = '/QuestionView';
  static Function(BuildContext ctx, Quiz quiz) push = (ctx, quiz) =>
      ctx.push(routeName, extra: quiz);
  const QuestionViewScreen({super.key, required this.quiz});

  final Quiz quiz;

  @override
  State<QuestionViewScreen> createState() => _QuestionViewScreenState();
}

class _QuestionViewScreenState extends State<QuestionViewScreen> {
  int? _selectedIndex;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    scheduleMicrotask(() {
      QuizState.of(context).setView(widget.quiz);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Selector<QuizState, Quiz?>(
      selector: (context, state) => state.view,
      builder: (context, quiz, child) {
        if (quiz == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Quiz')),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final samples = quiz.samples;
        final theme = Theme.of(context);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Quiz'),
            actions: [
              IconButton(
                onPressed: () {
                  QuestionEditScreen.open(context, quiz);
                },
                icon: const Icon(Icons.edit),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 타이머 표시
                Row(
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: 18,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${quiz.timer}초',
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 질문 카드
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    quiz.question,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // 선택지 목록
                ...List.generate(samples.length, (index) {
                  final isAnswer = quiz.answer == index + 1;
                  final isSelected = _selectedIndex == index;

                  Color? cardColor;
                  Color? borderColor;
                  if (_revealed) {
                    if (isAnswer) {
                      cardColor = Colors.green.shade50;
                      borderColor = Colors.green;
                    } else if (isSelected) {
                      cardColor = Colors.red.shade50;
                      borderColor = Colors.red;
                    }
                  } else if (isSelected) {
                    cardColor = theme.colorScheme.secondaryContainer;
                    borderColor = theme.colorScheme.secondary;
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Material(
                      color: cardColor ?? theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: _revealed
                            ? null
                            : () => setState(() => _selectedIndex = index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color:
                                  borderColor ??
                                  theme.colorScheme.outlineVariant,
                              width: (isSelected || (_revealed && isAnswer))
                                  ? 2
                                  : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              // 번호 원형 배지
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: (isSelected || (_revealed && isAnswer))
                                      ? (borderColor ??
                                            theme.colorScheme.primary)
                                      : theme
                                            .colorScheme
                                            .surfaceContainerHighest,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color:
                                        (isSelected || (_revealed && isAnswer))
                                        ? Colors.white
                                        : theme.colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  samples[index],
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                              // 정답/오답 아이콘
                              if (_revealed && isAnswer)
                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              if (_revealed && isSelected && !isAnswer)
                                const Icon(Icons.cancel, color: Colors.red),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 12),

                // 정답 확인 버튼
                FilledButton.icon(
                  onPressed: _selectedIndex == null
                      ? null
                      : () => setState(() => _revealed = !_revealed),
                  icon: Icon(_revealed ? Icons.refresh : Icons.visibility),
                  label: Text(_revealed ? '다시 풀기' : '정답 확인'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
