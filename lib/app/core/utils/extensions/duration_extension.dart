extension DurationExtension on Duration {
  String get durationText {
    String towDigit(int value) => value.toString().padLeft(2, '0');
    return '${inHours != 0 ? '${towDigit(inHours)}:' : ''}${towDigit(inMinutes.remainder(60))}:${towDigit(inSeconds.remainder(60))}';
  }
}

extension DurationStringExtension on String {
  String get formatDurationFromApi {
    final parts = split(':');
    final duration = Duration(
      hours: int.parse(parts[0]),
      minutes: int.parse(parts[1]),
      seconds: int.parse(parts[2]),
    );
    return duration.durationText;
  }
}
