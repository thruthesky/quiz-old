import 'package:quiz/models/quiz.model.dart';
import 'package:quiz/repositories/quiz.repository.dart';

/// Quiz 비즈니스 로직을 처리하는 서비스 클래스
class QuizService {
  QuizService._();
  static final QuizService _instance = QuizService._();
  static QuizService get instance => _instance;

  final QuizRepository _repository = QuizRepository.instance;

  /// 새 퀴즈 생성
  Future<Quiz> addQuiz({
    required String question,
    required int answer,
    int timer = 5,
    required String sample1,
    required String sample2,
    String? sample3,
    String? sample4,
    String? sample5,
    String? sample6,
  }) {
    final quiz = Quiz(
      question: question,
      answer: answer,
      timer: timer,
      sample1: sample1,
      sample2: sample2,
      sample3: sample3,
      sample4: sample4,
      sample5: sample5,
      sample6: sample6,
    );
    return _repository.create(quiz);
  }

  /// ID로 퀴즈 조회
  Future<Quiz?> getQuiz(int id) {
    return _repository.getById(id);
  }

  /// 전체 퀴즈 목록 조회
  Future<List<Quiz>> listQuizzes() {
    return _repository.getAll();
  }

  /// 퀴즈 수정
  Future<Quiz> updateQuiz(
    int id, {
    required String question,
    required int answer,
    int timer = 5,
    required String sample1,
    required String sample2,
    String? sample3,
    String? sample4,
    String? sample5,
    String? sample6,
  }) async {
    final quiz = Quiz(
      question: question,
      answer: answer,
      timer: timer,
      sample1: sample1,
      sample2: sample2,
      sample3: sample3,
      sample4: sample4,
      sample5: sample5,
      sample6: sample6,
    );
    final _quiz = await _repository.update(id, quiz);
    return _quiz!;
  }

  /// 퀴즈 삭제
  Future<bool> deleteQuiz(int id) async {
    return await _repository.delete(id);
  }
}
