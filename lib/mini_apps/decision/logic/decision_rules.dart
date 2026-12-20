import '../data/decision.dart';

const pickSeconds = 60;

String chooseFor(Decision decision) {
  final usual = decision.usual?.trim() ?? '';
  if (usual.isNotEmpty && decision.options.contains(usual)) return usual;
  return decision.options.first;
}

String secondsLine(int seconds) =>
    seconds <= 0 ? 'Time is up. Good enough.' : '$seconds s to pick';

String pickedLine(String choice) => 'Picked: $choice. Good enough.';

String timedOutLine(String choice) => 'Time is up. Good enough: $choice.';

String usualLine(Decision decision) {
  final usual = decision.usual?.trim() ?? '';
  return usual.isEmpty ? 'No usual saved yet.' : 'Usual: $usual';
}
