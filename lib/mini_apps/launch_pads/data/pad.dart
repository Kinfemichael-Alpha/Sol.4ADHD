class Pad {
  const Pad(this.id, this.name, this.items);

  final String id;
  final String name;
  final List<String> items;
}

const defaultPads = [
  Pad('leave', 'Leaving home', ['Keys', 'Wallet', 'Phone', 'Lights off', 'Door locked']),
  Pad('bed', 'Going to bed', ['Phone on charge', 'Alarm set', 'Clothes ready', 'Water by the bed']),
  Pad('work', 'Starting work', ['Water', 'Phone away', 'Open what you need']),
];
