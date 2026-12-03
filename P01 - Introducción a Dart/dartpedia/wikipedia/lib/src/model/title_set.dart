
class TitlesSet {
  final String canonical;
  final String normalized;
  final String display;

  TitlesSet({
    required this.canonical,
    required this.normalized,
    required this.display,
  });

  factory TitlesSet.fromJson(Map<String, Object?> json) {
    if (json case {
      'canonical': String canonical,
      'normalized': String normalized,
      'display': String display,
    }) {
      return TitlesSet(
        canonical: canonical,
        normalized: normalized,
        display: display,
      );
    }

    throw FormatException('Invalid title data');
  }

  @override
  String toString() => display;
}
