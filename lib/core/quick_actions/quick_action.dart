const quickCapture = 'capture';
const quickStart = 'start';
const quickDone = 'done';

const quickActionIds = <String>{quickCapture, quickStart, quickDone};

/// Maps a widget button to the mini app that completes it in one tap.
String? quickActionTarget(String? action) => switch (action) {
      quickCapture => 'brain_dump',
      quickStart => 'first_step',
      quickDone => 'reminders',
      _ => null,
    };
