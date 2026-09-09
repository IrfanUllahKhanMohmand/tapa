class Tapa {
  const Tapa({
    required this.id,
    required this.lineOne,
    required this.lineTwo,
    required this.theme,
    required this.attribution,
  });

  final String id;
  final String lineOne;
  final String lineTwo;
  final String theme;
  final String attribution;

  String get couplet => '$lineOne\n$lineTwo';

  String get themeLabel => switch (theme) {
    'love' => 'مینه',
    'war' => 'جګړه',
    'separation' => 'بېلېدنه',
    _ => theme,
  };

  factory Tapa.fromJson(Map<String, dynamic> json) {
    return Tapa(
      id: json['id'] as String,
      lineOne: json['lineOne'] as String,
      lineTwo: json['lineTwo'] as String,
      theme: json['theme'] as String,
      attribution: json['attribution'] as String,
    );
  }
}
