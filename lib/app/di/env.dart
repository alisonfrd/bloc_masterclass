class Env {
  static const rawgApiKey = String.fromEnvironment('RAWG_API_KEY');

  static void validate() {
    if (rawgApiKey.isEmpty) {
      throw Exception(
        'RAWG_API_KEY not set. Run with: --dart-define=RAWG_API_KEY=YOUR_KEY',
      );
    }
  }
}
