const prepChoices = [0, 10, 20, 30];
const travelChoices = [0, 10, 20, 30, 45, 60];

/// When to start getting ready: event time minus prep minus travel minutes.
DateTime leaveBy(DateTime event, {required int prep, required int travel}) =>
    event.subtract(Duration(minutes: prep + travel));

/// Time to head out the door: event time minus travel minutes only.
DateTime headOutAt(DateTime event, {required int travel}) =>
    event.subtract(Duration(minutes: travel));
