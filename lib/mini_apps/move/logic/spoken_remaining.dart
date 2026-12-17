/// Remaining time in words, for people who do not want to read digits.
String spokenRemaining(Duration left) {
  final seconds = left.inSeconds;
  if (seconds <= 0) return 'time is up';
  if (seconds < 60) return 'less than a minute left';
  if (seconds > 3600) return 'more than an hour left';
  final minutes = (seconds / 60).round();
  if (minutes <= 1) return '1 minute left';
  if (minutes <= 30) return 'about $minutes minutes left';
  final rounded = ((seconds / 300).round() * 5).clamp(30, 60);
  return 'about $rounded minutes left';
}
