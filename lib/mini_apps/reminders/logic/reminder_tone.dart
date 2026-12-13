enum ReminderTone { gentle, firm, playful }

extension ReminderToneText on ReminderTone {
  String get label => switch (this) {
        ReminderTone.gentle => 'Gentle',
        ReminderTone.firm => 'Firm',
        ReminderTone.playful => 'Playful',
      };

  List<String> get titles => switch (this) {
        ReminderTone.gentle => ['Whenever you are ready', 'Still on your list', 'Just a gentle check'],
        ReminderTone.firm => ['Time for this', 'Do it now', 'Last call'],
        ReminderTone.playful => ['Quest time!', 'The task is still waiting', 'Final boss incoming'],
      };

  String get tail => switch (this) {
        ReminderTone.gentle => 'If it can wait, tap Tomorrow.',
        ReminderTone.firm => 'Decide now: do it, or tap Tomorrow.',
        ReminderTone.playful => 'Win it now, or move it to tomorrow.',
      };
}

ReminderTone toneFromName(String? name) => ReminderTone.values.firstWhere(
      (t) => t.name == name,
      orElse: () => ReminderTone.gentle,
    );
