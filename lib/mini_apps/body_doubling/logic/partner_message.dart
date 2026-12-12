import 'partner_state.dart';

String partnerMessageFor(PartnerState state, int elapsedSeconds) {
  switch (state) {
    case PartnerState.idle:
      return 'Tell me what you\'ll work on.';
    case PartnerState.waiting:
      return 'Great! I\'ll be right here with you.';
    case PartnerState.active:
      if (elapsedSeconds < 60) return 'Started! I\'m here too. 🌟';
      if (elapsedSeconds < 300) return 'You\'re doing great. Keep going!';
      if (elapsedSeconds < 600) return 'Halfway there. You\'ve got this.';
      return 'Almost done. So proud of you.';
    case PartnerState.finished:
      return 'Done! That was amazing.';
  }
}
