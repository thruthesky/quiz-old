/// Quiz 테이블의 데이터 모델
class Quiz {
  final int? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String question;
  final int answer;
  final int timer;
  final String sample1;
  final String sample2;
  final String? sample3;
  final String? sample4;
  final String? sample5;
  final String? sample6;

  Quiz({
    this.id,
    this.createdAt,
    this.updatedAt,
    required this.question,
    required this.answer,
    this.timer = 5,
    required this.sample1,
    required this.sample2,
    this.sample3,
    this.sample4,
    this.sample5,
    this.sample6,
  });

  /// DB 결과 Row(Map)에서 Quiz 객체 생성
  factory Quiz.fromMap(Map<String, dynamic> map) {
    return Quiz(
      id: map['id'] as int,
      createdAt: map['created_at'] as DateTime?,
      updatedAt: map['updated_at'] as DateTime?,
      question: map['question'] as String,
      answer: map['answer'] as int,
      timer: map['timer'] as int,
      sample1: map['sample1'] as String,
      sample2: map['sample2'] as String,
      sample3: map['sample3'] as String?,
      sample4: map['sample4'] as String?,
      sample5: map['sample5'] as String?,
      sample6: map['sample6'] as String?,
    );
  }

  /// null이 아닌 선택지 목록 반환
  List<String> get samples {
    return [
      sample1,
      sample2,
      ?sample3,
      ?sample4,
      ?sample5,
      ?sample6,
    ];
  }

  /// Quiz 객체를 DB insert/update용 Map으로 변환
  Map<String, dynamic> toMap() {
    return {
      'question': question,
      'answer': answer,
      'timer': timer,
      'sample1': sample1,
      'sample2': sample2,
      'sample3': sample3,
      'sample4': sample4,
      'sample5': sample5,
      'sample6': sample6,
    };
  }
}
