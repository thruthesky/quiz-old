import 'package:postgres/postgres.dart';
import 'package:quiz/models/quiz.model.dart';
import 'package:quiz/utils/db.util.dart';

/// Quiz 테이블의 CRUD 작업을 담당하는 싱글톤 리포지토리
class QuizRepository {
  QuizRepository._();
  static final QuizRepository _instance = QuizRepository._();
  static QuizRepository get instance => _instance;

  final Db _db = Db.instance;

  /// 새 퀴즈 생성. 생성된 Quiz 반환.
  Future<Quiz> create(Quiz quiz) async {
    final conn = await _db.connection;
    final result = await conn.execute(
      Sql.named(
        'INSERT INTO quiz (question, answer, timer, sample1, sample2, sample3, sample4, sample5, sample6) '
        'VALUES (@question, @answer, @timer, @sample1, @sample2, @sample3, @sample4, @sample5, @sample6) '
        'RETURNING *',
      ),
      parameters: quiz.toMap(),
    );
    return Quiz.fromMap(result.first.toColumnMap());
  }

  /// ID로 퀴즈 조회. 없으면 null 반환.
  Future<Quiz?> getById(int id) async {
    final conn = await _db.connection;
    final result = await conn.execute(
      Sql.named('SELECT * FROM quiz WHERE id = @id'),
      parameters: {'id': id},
    );
    if (result.isEmpty) return null;
    return Quiz.fromMap(result.first.toColumnMap());
  }

  /// 전체 퀴즈 목록 조회
  Future<List<Quiz>> getAll() async {
    final conn = await _db.connection;
    final result = await conn.execute('SELECT * FROM quiz ORDER BY id DESC');
    return result.map((row) => Quiz.fromMap(row.toColumnMap())).toList();
  }

  /// 퀴즈 수정. 수정된 Quiz 반환. 해당 ID가 없으면 null 반환.
  Future<Quiz?> update(int id, Quiz quiz) async {
    final conn = await _db.connection;
    final params = quiz.toMap();
    params['id'] = id;
    final result = await conn.execute(
      Sql.named(
        'UPDATE quiz SET '
        'question = @question, answer = @answer, timer = @timer, '
        'sample1 = @sample1, sample2 = @sample2, sample3 = @sample3, '
        'sample4 = @sample4, sample5 = @sample5, sample6 = @sample6, '
        "updated_at = (now() AT TIME ZONE 'utc') "
        'WHERE id = @id RETURNING *',
      ),
      parameters: params,
    );
    if (result.isEmpty) return null;
    return Quiz.fromMap(result.first.toColumnMap());
  }

  /// 퀴즈 삭제. 삭제 성공 여부 반환.
  Future<bool> delete(int id) async {
    final conn = await _db.connection;
    final result = await conn.execute(
      Sql.named('DELETE FROM quiz WHERE id = @id'),
      parameters: {'id': id},
    );
    return result.affectedRows > 0;
  }
}
