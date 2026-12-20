import 'package:material_ui/material_ui.dart';

class CheckItem {
  const CheckItem(this.id, this.label, this.icon);

  final String id;
  final String label;
  final IconData icon;
}

const defaultChecks = [
  CheckItem('door', 'Door locked', Icons.lock_outline),
  CheckItem('stove', 'Stove off', Icons.local_fire_department_outlined),
  CheckItem('meds', 'Medicine taken', Icons.medication_outlined),
  CheckItem('keys', 'Keys, wallet, phone', Icons.key_outlined),
];
