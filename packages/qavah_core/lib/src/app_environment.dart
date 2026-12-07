/// Deployment environment identifiers supported across Qavah applications.
enum QavahEnvironment {
  /// Local and Firebase development environment (`qavah-dev`).
  dev('dev'),

  /// Closed-testing and production environment (`qavah-prod`).
  prod('prod');

  const QavahEnvironment(this.key);

  /// Short environment identifier used in build flags and diagnostics.
  final String key;

  /// Resolves a [QavahEnvironment] from a `--dart-define=QAVAH_ENV=...` value.
  static QavahEnvironment fromKey(String raw) {
    return switch (raw.trim().toLowerCase()) {
      'prod' || 'production' => QavahEnvironment.prod,
      _ => QavahEnvironment.dev,
    };
  }
}
