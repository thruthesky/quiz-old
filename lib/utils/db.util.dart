import 'package:postgres/postgres.dart';

/// PostgreSQL 데이터베이스 연결을 관리하는 싱글톤 유틸리티 클래스
class Db {
  Db._();
  static final Db _instance = Db._();
  static Db get instance => _instance;

  Connection? _connection;

  /// 데이터베이스 연결을 반환. 연결이 없으면 새로 생성.
  Future<Connection> get connection async {
    if (_connection != null) {
      return _connection!;
    }
    _connection = await Connection.open(
      Endpoint(
        host: 'study-supabase-20c378-167-88-45-173.traefik.me',
        port: 6543,
        database: 'postgres',
        username: 'postgres.your-tenant-id',
        password: '0udjxbvgupzyvqi0jpdw1nfefrrvuvbs',
      ),
      settings: ConnectionSettings(sslMode: SslMode.disable),
    );
    return _connection!;
  }

  /// 데이터베이스 연결 종료
  Future<void> close() async {
    await _connection?.close();
    _connection = null;
  }
}
