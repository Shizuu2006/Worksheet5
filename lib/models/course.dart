class Course {
  final String code;
  final String title;
  final int credits;
  final String status;
  final String description;

  const Course({
    required this.code,
    required this.title,
    required this.credits,
    required this.status,
    required this.description,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      code: _stringField(json, 'code'),
      title: _stringField(json, 'title'),
      credits: _creditsField(json['credits']),
      status: _stringField(json, 'status'),
      description: _stringField(json, 'description'),
    );
  }

  static String _stringField(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is String) return value;
    throw FormatException('Expected "$key" to be a string.');
  }

  static int _creditsField(Object? value) {
    if (value is int) return value;
    if (value is num && value.isFinite && value == value.roundToDouble()) {
      return value.toInt();
    }
    if (value is String) {
      final parsed = int.tryParse(value.trim());
      if (parsed != null) return parsed;
    }
    throw const FormatException('Expected "credits" to be an integer.');
  }
}
